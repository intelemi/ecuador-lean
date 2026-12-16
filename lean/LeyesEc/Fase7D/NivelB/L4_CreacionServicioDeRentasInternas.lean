import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CreacionServicioDeRentasInternas

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos)
de la **Ley de Creación del Servicio de Rentas Internas**
(R.O. 206, 02-12-1997; última reforma 25-02-2022; 31/31 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- `peldaño`: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 4 (`inconstitucional`) y Art. 19 (`derogado`) carecen de efecto operativo vigente en el corpus y se clasifican como `.no_operativa`.
  - Art. 7 conserva facultades vigentes en los numerales 1, 3, 4, 5, 6, 8, 9, 11, 12, 13 y 16 (los numerales 2, 7, 10, 14, 15, 17, 18 y 19 fueron declarados inconstitucionales).
  - Art. 5: plazo máximo de `15` días para designar Director General ante ausencia definitiva.
  - Art. 12: declaración patrimonial complementaria anual dentro de los primeros `30` días de cada año.
  - Art. 15: deber de denuncia por incrementos patrimoniales no justificados respecto de ex-funcionarios hasta `5` años después y parientes dentro del `2`do grado de consanguinidad o afinidad.
  - Disposición Transitoria Segunda: indemnización DGR de `10.000.000` sucres base + `4` × remuneración promedio × años, con tope de `160.000.000` sucres.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CreacionServicioDeRentasInternas

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (31/31 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-servicio-de-rentas-internas"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 31
  , fechaVigenciaDesde := 19971202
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
  , "art-21-innum-1"
  , "art-22"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-transitoria-sexta"
  , "disposicion-final-unica"
  , "disposicion-reformatoria-ley-99-41-transitoria-cuarta"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive MiembroComitePoliticaTributariaArt3 where
  | finanzasPublicas
  | planificacionNacional
  | delegadoSectorProduccion
  | directorSenae
  | directorSri
  | otraEntidad
  deriving DecidableEq, Repr, BEq

inductive RolComitePoliticaArt3 where
  | presidenteConVoto
  | miembroConVoto
  | miembroVozSinVoto
  | secretarioVozSinVoto
  | noIntegrante
  deriving DecidableEq, Repr, BEq

inductive EspecialidadTituloDirectorArt6 where
  | derecho
  | economia
  | administracion
  | contabilidad
  | auditoria
  | otraEspecialidad
  deriving DecidableEq, Repr, BEq

inductive FacultadDirectorArt9 where
  | absolucionConsultas
  | resolucionReclamos
  | recursoReposicion
  | recursoRevision
  | normativaGeneralArt8
  | gestionAdministrativaYDeterminacion
  deriving DecidableEq, Repr, BEq

inductive ActividadExternaFuncionarioArt14 where
  | ninguna
  | docenciaUniversitaria
  | ejercicioProfesionalOComercio
  | cargoDirectivoEntidadLucro
  | dignidadEleccionPopular
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1, Art. 2 y Art. 3
def naturalezaSRIArt1
    (autonomiaAdminFinancieraOperativa sedeQuito jurisdiccionNacional : Bool) : Bool :=
  autonomiaAdminFinancieraOperativa && sedeQuito && jurisdiccionNacional

def competenciaSRIArt2
    (esTributoInternoEstadoOAsignadoPorLey : Bool) (asignadoPorLeyAOtraAutoridad : Bool) : Bool :=
  esTributoInternoEstadoOAsignadoPorLey && !asignadoPorLeyAOtraAutoridad

def rolEnComitePoliticaTributariaArt3 (m : MiembroComitePoliticaTributariaArt3) : RolComitePoliticaArt3 :=
  match m with
  | .finanzasPublicas => .presidenteConVoto
  | .planificacionNacional | .delegadoSectorProduccion => .miembroConVoto
  | .directorSenae => .miembroVozSinVoto
  | .directorSri => .secretarioVozSinVoto
  | .otraEntidad => .noIntegrante

-- Art. 5 y Art. 6
def plazoDesignacionDefinitivaDiasArt5 : Dias := ⟨15⟩

def designacionDirectorEnPlazoArt5
    (nombradoPorPresidente ausenciaDefinitiva : Bool) (diasDesdeAusencia : Dias) : Bool :=
  nombradoPorPresidente &&
  (!ausenciaDefinitiva || decide (diasDesdeAusencia.valor ≤ plazoDesignacionDefinitivaDiasArt5.valor))

def cumpleRequisitosDirectorArt6
    (esEcuatoriano : Bool) (esp : EspecialidadTituloDirectorArt6)
    (experienciaTributaria honorabilidadSinSentenciaNiPlenario : Bool) : Bool :=
  let espOk :=
    match esp with
    | .otraEspecialidad => false
    | _ => true
  esEcuatoriano && espOk && experienciaTributaria && honorabilidadSinSentenciaNiPlenario

-- Art. 7, Art. 8, Art. 9 y Art. 10
def atribucionDirectorGeneralArt7
    (numeralVigenteNoInconstitucional : Bool) (esConsultaORevisionIndelegable delegada : Bool) : Bool :=
  numeralVigenteNoInconstitucional && !(esConsultaORevisionIndelegable && delegada)

def actoNormativoDirectorValidoArt8
    (dictadoPorDirectorGeneral : Bool) (delegado : Bool)
    (publicadoEnRO contrariaLeyOReglamento : Bool) : Bool :=
  dictadoPorDirectorGeneral && !delegado && publicadoEnRO && !contrariaLeyOReglamento

def competenciaDireccionDesconcentradaArt9 (f : FacultadDirectorArt9) (delegadaArt10 : Bool) : Bool :=
  match f with
  | .gestionAdministrativaYDeterminacion => true
  | .resolucionReclamos => delegadaArt10
  | .absolucionConsultas | .recursoReposicion | .recursoRevision | .normativaGeneralArt8 => false

def delegacionReclamosArt10
    (esDirectorRegionalOProvincial delegadoPorDirectorGeneral : Bool) : Bool :=
  esDirectorRegionalOProvincial && delegadoPorDirectorGeneral

-- Art. 11, Art. 12, Art. 13, Art. 14 y Art. 15
def habilitadoNombramientoPersonalArt11
    (cumpleRequisitosPuesto aproboCursoCapacitacion ganoConcurso : Bool) : Bool :=
  cumpleRequisitosPuesto && aproboCursoCapacitacion && ganoConcurso

def diasDeclaracionAnualMaxArt12 : Dias := ⟨30⟩

def cumpleDeclaracionPatrimonialArt12
    (declaracionInicialAlPosesionarse : Bool) (diasDelAnioPresentacionAnual : Dias) : Bool :=
  declaracionInicialAlPosesionarse &&
  decide (diasDelAnioPresentacionAnual.valor ≥ 1 &&
          diasDelAnioPresentacionAnual.valor ≤ diasDeclaracionAnualMaxArt12.valor)

def responsableDirectoPerjuicioArt13 (actoUOmisionCausaPerjuicioFiscoOContribuyente : Bool) : Bool :=
  actoUOmisionCausaPerjuicioFiscoOContribuyente

def actividadCompatibleFuncionarioArt14 (a : ActividadExternaFuncionarioArt14) : Bool :=
  match a with
  | .ninguna | .docenciaUniversitaria => true
  | .ejercicioProfesionalOComercio | .cargoDirectivoEntidadLucro | .dignidadEleccionPopular => false

def aniosExFuncionarioArt15 : Anios := ⟨5⟩
def gradoParentescoMaxArt15 : Nat := 2

def sujetoADenunciaPatrimonialArt15
    (incrementoNoJustificado : Bool) (esActivo : Bool)
    (aniosDesdeSalida : Anios) (gradoParentesco : Nat) : Bool :=
  incrementoNoJustificado &&
  (esActivo || decide (aniosDesdeSalida.valor ≤ aniosExFuncionarioArt15.valor)) &&
  decide (gradoParentesco ≤ gradoParentescoMaxArt15)

-- Art. 16, Art. 17, Art. 18, Art. 20, Art. 21, Art. 21-innum-1 y Art. 22
def controlExternoContraloriaValidoArt16
    (ejercidoPorContraloria intervieneEnFacultadTributaria : Bool) : Bool :=
  ejercidoPorContraloria && !intervieneEnFacultadTributaria

def controlInternoYAuditoriaArt17
    (metodosControlInterno informeAuditorPresentadoATresOrganos : Bool) : Bool :=
  metodosControlInterno && informeAuditorPresentadoATresOrganos

def integraPatrimonioSRIArt18 (bienExDGROAdquiridoAsignado : Bool) : Bool :=
  bienExDGROAdquiridoAsignado

def obligadoEntregarInformacionSRIArt20
    (esEntidadPublicaPrivadaFinancieraOPersonaNatural vinculadaAControlTributario : Bool) : Bool :=
  esEntidadPublicaPrivadaFinancieraOPersonaNatural && vinculadaAControlTributario

def sujetoActivoYAdministracionSustituidaArt21 (esTributoExDGR : Bool) : Bool :=
  esTributoExDGR

def cumpleRegistroBeneficiarioFinalArt21Innum1
    (identificaCadenaTitularidadYControl declaracionActualizadaDebidaDiligencia : Bool) : Bool :=
  identificaCadenaTitularidadYControl && declaracionActualizadaDebidaDiligencia

def normaDerogadaArt22 (esDisposicionExpresaOIncompatible : Bool) : Bool :=
  esDisposicionExpresaOIncompatible

-- Disposiciones Transitorias, Final y Reformatoria
def fechaInicioSRI_DT1 : FechaCalendario := ⟨1998, 1, 1⟩

def inicioActividadesSRIDT1
    (fechaConsulta : FechaCalendario) (recibioIndemnizacionDT2 : Bool) : Bool :=
  fechaLe fechaInicioSRI_DT1 fechaConsulta && !recibioIndemnizacionDT2

def baseIndemnizacionSucresDT2 : Nat := 10000000
def multiplicadorAnualDT2 : Nat := 4
def topeIndemnizacionSucresDT2 : Nat := 160000000

def indemnizacionDGRSucresDT2
    (noSeleccionadoSRI : Bool) (remuneracionMensualPromedio aniosServicio : Nat) : Nat :=
  if !noSeleccionadoSRI then
    0
  else
    let calculada := baseIndemnizacionSucresDT2 + remuneracionMensualPromedio * multiplicadorAnualDT2 * aniosServicio
    min calculada topeIndemnizacionSucresDT2

def nombramientoTransitorioEnPlazoDT3 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoDesignacionDefinitivaDiasArt5.valor)

def gastoTransitorioAutorizadoDT4 (aprobadoEnPresupuestoEspecialDirectorio : Bool) : Bool :=
  aprobadoEnPresupuestoEspecialDirectorio

def sedeComiteTributarioDT5 (enSedeRegionalOCapitalProvincialPriorizada : Bool) : Bool :=
  enSedeRegionalOCapitalProvincialPriorizada

def competenciaTransitoriaTramitesPreviosDT6
    (esRecursoRevisionPrevio : Bool) (resuelveDirectorGeneralSRI resuelveComiteTributario : Bool) : Bool :=
  if esRecursoRevisionPrevio then resuelveDirectorGeneralSRI else resuelveComiteTributario

def leyVigenteDesdeRO_DFU
    (publicadaEnRO : Bool) (fechaConsulta fechaPublicacion : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaPublicacion fechaConsulta

def plazoContratacionDirectaAniosLey9941 : Anios := ⟨2⟩

def contratacionDirectaLey9941EnPlazo
    (autorizadoPorDirectorio : Bool) (aniosDesdePublicacionLey9941 : Anios) : Bool :=
  autorizadoPorDirectorio &&
  decide (aniosDesdePublicacionLey9941.valor ≤ plazoContratacionDirectaAniosLey9941.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 31/31
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Creación del SRI como entidad técnica y autónoma de derecho público, con sede en Quito y jurisdicción nacional."
    , funcionesAsociadas := ["naturalezaSRIArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_mixta
    , resumen := "Facultades, atribuciones y obligaciones del SRI en determinación, recaudación, control tributario y registro de beneficiarios finales."
    , funcionesAsociadas := ["competenciaSRIArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Conformación interinstitucional del Comité de Política Tributaria con voto y con voz sin voto."
    , funcionesAsociadas := ["rolEnComitePoliticaTributariaArt3"] }
  , { unidadId := "art-4"
    , categoria := .no_operativa
    , resumen := "Artículo declarado inconstitucional sin efecto operativo vigente en el corpus consolidado."
    , funcionesAsociadas := [] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Nombramiento del Director General del SRI por el Presidente de la República, subrogación y plazo máximo de 15 días en ausencia definitiva."
    , funcionesAsociadas := ["designacionDirectorEnPlazoArt5", "plazoDesignacionDefinitivaDiasArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Requisitos legales de nacionalidad, título profesional, experiencia tributaria e idoneidad para ser Director General del SRI."
    , funcionesAsociadas := ["cumpleRequisitosDirectorArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_mixta
    , resumen := "Funciones vigentes del Director General (numerales 1, 3–6, 8–9, 11–13 y 16), excluidos los numerales declarados inconstitucionales."
    , funcionesAsociadas := ["atribucionDirectorGeneralArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Potestad normativa indelegable del Director del SRI mediante resoluciones o circulares publicadas en el Registro Oficial."
    , funcionesAsociadas := ["actoNormativoDirectorValidoArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_derrotable
    , resumen := "Desconcentración en direcciones regionales y provinciales, con exclusión expresa de consultas, revisión y potestad normativa."
    , funcionesAsociadas := ["competenciaDireccionDesconcentradaArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Delegación a Directores Regionales y Provinciales para conocer y resolver reclamos administrativos, títulos de crédito, compensación y prescripción."
    , funcionesAsociadas := ["delegacionReclamosArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Régimen técnico de personal, Estatuto Especial y exigencia obligatoria de requisitos, curso aprobado y concurso de méritos."
    , funcionesAsociadas := ["habilitadoNombramientoPersonalArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Declaración juramentada patrimonial inicial y actualización anual dentro de los primeros 30 días de cada año bajo causal de destitución."
    , funcionesAsociadas := ["cumpleDeclaracionPatrimonialArt12", "diasDeclaracionAnualMaxArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Responsabilidad directa de funcionarios del SRI por actos u omisiones que causen perjuicio al Fisco o a contribuyentes."
    , funcionesAsociadas := ["responsableDirectoPerjuicioArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_derrotable
    , resumen := "Dedicación exclusiva e incompatibilidades de funcionarios del SRI, salvo la docencia universitaria."
    , funcionesAsociadas := ["actividadCompatibleFuncionarioArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Denuncia obligatoria por incrementos patrimoniales injustificados de funcionarios, ex-funcionarios (hasta 5 años) y parientes (hasta 2do grado)."
    , funcionesAsociadas := ["sujetoADenunciaPatrimonialArt15", "aniosExFuncionarioArt15", "gradoParentescoMaxArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_derrotable
    , resumen := "Control externo por la Contraloría General del Estado sin injerencia en el ejercicio de facultades de administración tributaria."
    , funcionesAsociadas := ["controlExternoContraloriaValidoArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Mecanismos de control interno y Unidad de Auditoría Interna del SRI con reporte al Director General, Directorio y Contralor."
    , funcionesAsociadas := ["controlInternoYAuditoriaArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Integración del patrimonio del SRI con los bienes de la Dirección General de Rentas y adquisiciones o asignaciones."
    , funcionesAsociadas := ["integraPatrimonioSRIArt18"] }
  , { unidadId := "art-19"
    , categoria := .no_operativa
    , resumen := "Artículo expresamente derogado sin efecto operativo vigente en el corpus consolidado."
    , funcionesAsociadas := [] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Obligación general de entrega de información tributaria al SRI y uso estadístico oportuno."
    , funcionesAsociadas := ["obligadoEntregarInformacionSRIArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Reformas orgánicas a LRTI, Código Tributario, Decreto Supremo 832 (RUC) y demás leyes sustituyendo a la DGR por el SRI."
    , funcionesAsociadas := ["sujetoActivoYAdministracionSustituidaArt21"] }
  , { unidadId := "art-21-innum-1"
    , categoria := .regla_mixta
    , resumen := "Registro de Beneficiarios Finales a cargo del SRI, deberes societarios de debida diligencia e intercambio internacional."
    , funcionesAsociadas := ["cumpleRegistroBeneficiarioFinalArt21Innum1"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Derogatorias expresas y tácitas de normas anteriores de la LRTI, LOAFYC y Decreto Ley 05."
    , funcionesAsociadas := ["normaDerogadaArt22"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Inicio de operaciones del SRI el 1 de enero de 1998, supresión de la DGR e incorporación selectiva de personal no indemnizado."
    , funcionesAsociadas := ["inicioActividadesSRIDT1", "fechaInicioSRI_DT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Fórmula de indemnización en sucres para funcionarios no seleccionados de la DGR (10M base + 4×remuneración×años, tope 160M)."
    , funcionesAsociadas := ["indemnizacionDGRSucresDT2", "baseIndemnizacionSucresDT2", "topeIndemnizacionSucresDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo transitorio de 15 días para designación del Director General y conformación del Directorio."
    , funcionesAsociadas := ["nombramientoTransitorioEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Autorización transitoria de contratación técnica y gastos con cargo al presupuesto especial del SRI."
    , funcionesAsociadas := ["gastoTransitorioAutorizadoDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Instalación gradual de comités tributarios en sedes regionales y capitales provinciales."
    , funcionesAsociadas := ["sedeComiteTributarioDT5"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Asignación de reclamos y reposiciones previas a comités tributarios y recursos de revisión previos al Director General del SRI."
    , funcionesAsociadas := ["competenciaTransitoriaTramitesPreviosDT6"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO_DFU"] }
  , { unidadId := "disposicion-reformatoria-ley-99-41-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Autorización transitoria de 2 años para contratación directa del SRI previa autorización del Directorio (Ley 99-41)."
    , funcionesAsociadas := ["contratacionDirectaLey9941EnPlazo", "plazoContratacionDirectaAniosLey9941"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_art8_acto_normativo_indelegable :
    ∀ (dir pub contra : Bool),
      actoNormativoDirectorValidoArt8 dir true pub contra = false := by
  intro dir pub contra
  unfold actoNormativoDirectorValidoArt8
  simp

theorem thm_art14_solo_docencia_compatible :
    ∀ (a : ActividadExternaFuncionarioArt14),
      actividadCompatibleFuncionarioArt14 a = true →
      a = .ninguna ∨ a = .docenciaUniversitaria := by
  intro a h
  cases a with
  | ninguna => exact Or.inl rfl
  | docenciaUniversitaria => exact Or.inr rfl
  | ejercicioProfesionalOComercio => contradiction
  | cargoDirectivoEntidadLucro => contradiction
  | dignidadEleccionPopular => contradiction

theorem thm_dt2_indemnizacion_acotada_160m :
    ∀ (noSel : Bool) (rem anios : Nat),
      indemnizacionDGRSucresDT2 noSel rem anios ≤ 160000000 := by
  intro noSel rem anios
  unfold indemnizacionDGRSucresDT2 topeIndemnizacionSucresDT2
  cases noSel with
  | false => simp
  | true =>
    simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte]
    exact Nat.min_le_right _ _

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 1 - 3
    naturalezaSRIArt1 true true true = true ∧
    competenciaSRIArt2 true false = true ∧
    rolEnComitePoliticaTributariaArt3 .finanzasPublicas = .presidenteConVoto ∧
    rolEnComitePoliticaTributariaArt3 .directorSri = .secretarioVozSinVoto ∧
    -- Art. 5 (14/15/16 días) y Art. 6
    designacionDirectorEnPlazoArt5 true true ⟨14⟩ = true ∧
    designacionDirectorEnPlazoArt5 true true ⟨15⟩ = true ∧
    designacionDirectorEnPlazoArt5 true true ⟨16⟩ = false ∧
    cumpleRequisitosDirectorArt6 true .economia true true = true ∧
    -- Art. 7 - 11
    atribucionDirectorGeneralArt7 true true false = true ∧
    actoNormativoDirectorValidoArt8 true false true false = true ∧
    competenciaDireccionDesconcentradaArt9 .resolucionReclamos true = true ∧
    competenciaDireccionDesconcentradaArt9 .absolucionConsultas true = false ∧
    delegacionReclamosArt10 true true = true ∧
    habilitadoNombramientoPersonalArt11 true true true = true ∧
    -- Art. 12 (0/1..30/31 días)
    cumpleDeclaracionPatrimonialArt12 true ⟨0⟩ = false ∧
    cumpleDeclaracionPatrimonialArt12 true ⟨1⟩ = true ∧
    cumpleDeclaracionPatrimonialArt12 true ⟨29⟩ = true ∧
    cumpleDeclaracionPatrimonialArt12 true ⟨30⟩ = true ∧
    cumpleDeclaracionPatrimonialArt12 true ⟨31⟩ = false ∧
    -- Art. 13 - 15 (ex-funcionario 4/5/6 años; parentesco 1/2/3 grado)
    responsableDirectoPerjuicioArt13 true = true ∧
    actividadCompatibleFuncionarioArt14 .docenciaUniversitaria = true ∧
    actividadCompatibleFuncionarioArt14 .cargoDirectivoEntidadLucro = false ∧
    sujetoADenunciaPatrimonialArt15 true false ⟨4⟩ 2 = true ∧
    sujetoADenunciaPatrimonialArt15 true false ⟨5⟩ 2 = true ∧
    sujetoADenunciaPatrimonialArt15 true false ⟨6⟩ 2 = false ∧
    sujetoADenunciaPatrimonialArt15 true true ⟨0⟩ 1 = true ∧
    sujetoADenunciaPatrimonialArt15 true true ⟨0⟩ 2 = true ∧
    sujetoADenunciaPatrimonialArt15 true true ⟨0⟩ 3 = false ∧
    -- Art. 16 - 22
    controlExternoContraloriaValidoArt16 true false = true ∧
    controlInternoYAuditoriaArt17 true true = true ∧
    integraPatrimonioSRIArt18 true = true ∧
    obligadoEntregarInformacionSRIArt20 true true = true ∧
    sujetoActivoYAdministracionSustituidaArt21 true = true ∧
    cumpleRegistroBeneficiarioFinalArt21Innum1 true true = true ∧
    normaDerogadaArt22 true = true ∧
    -- DT1 - DT6, DFU, Ley 99-41 (1/2/3 años)
    inicioActividadesSRIDT1 ⟨1998, 1, 1⟩ false = true ∧
    inicioActividadesSRIDT1 ⟨1997, 12, 31⟩ false = false ∧
    -- DT2: base 10.000.000 (anios=0), multiplicador 4 (rem=1, anios=1 -> 10.000.004), tope 160.000.000
    indemnizacionDGRSucresDT2 true 1 0 = 10000000 ∧
    indemnizacionDGRSucresDT2 true 1 1 = 10000004 ∧
    indemnizacionDGRSucresDT2 true 10000000 4 = 160000000 ∧
    nombramientoTransitorioEnPlazoDT3 ⟨15⟩ = true ∧
    nombramientoTransitorioEnPlazoDT3 ⟨16⟩ = false ∧
    gastoTransitorioAutorizadoDT4 true = true ∧
    sedeComiteTributarioDT5 true = true ∧
    competenciaTransitoriaTramitesPreviosDT6 true true false = true ∧
    leyVigenteDesdeRO_DFU true ⟨1997, 12, 2⟩ ⟨1997, 12, 2⟩ = true ∧
    contratacionDirectaLey9941EnPlazo true ⟨1⟩ = true ∧
    contratacionDirectaLey9941EnPlazo true ⟨2⟩ = true ∧
    contratacionDirectaLey9941EnPlazo true ⟨3⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CreacionServicioDeRentasInternas
