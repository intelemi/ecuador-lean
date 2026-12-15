import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_EmprendimientoEInnovacion

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos,
sin evaluación nativa externa) de la **Ley Orgánica de Emprendimiento e Innovación**
(R.O. 151, Suplemento, 28-02-2020; 89/89 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`

## Anomalías y tensiones normativas detectadas en el corpus
1. `art-6`: El listado de integrantes del CONEIN repite el literal `h)` al final (después de `l)`).
2. `art-12` vs `art-3`: El Art. 12 ancla literalmente la antigüedad `< 5 años` `"a la fecha de entrada en vigencia de esta Ley"` (28-02-2020), lo que en lectura literal congelaría el acceso al RNE.
3. `art-12-1`: Remite erróneamente a `"los artículos II y 12"` (numeral romano `II` en lugar de `11`, cuando el Art. 11 versa sobre la Estrategia Nacional y no sobre incentivos).
4. `art-44` y `art-45`: En el corpus, los artículos laborales figuran bajo la ruta del Capítulo VI (*Fondos Colaborativos*) y no existe Capítulo VII antes del Capítulo VIII (*Reestructuración*, Art. 46).
5. `art-27`: Tensión entre el tope máximo del `49 %` de capital societario para inversión ángel y la cláusula final que faculta exclusivamente al fundador para resolver sobre el porcentaje del capital societario.
6. `art-34` vs `art-41`: La categoría de inversión en acciones restringe la captación a una `"compañía anónima constituida"`, excluyendo a las S.A.S. creadas por la misma Ley; el tope de `1.000 SBU` del Art. 41 aplica sin distinción de categoría (incluso donaciones/recompensas).
7. `art-55` (quórum): El primer inciso exige firma de `≥ 2` acreedores que sumen `> 50 %` del pasivo materia de negociación, mientras el tercer inciso declara vinculante el acuerdo aprobado por `"la mayoría de acreedores presentes"`, generando posible conflicto cuando los presentes no superan el `50 %` del pasivo total negociado.
8. `disposicion-reformatoria-quinta`, `octava` y `novena`: En el corpus oficial los textos sustitutivos/insertados (Art. 144 Ley de Compañías, sección S.A.S. y sección B.I.C.) aparecen omitidos tras los dos puntos introductorios.
9. `disposicion-transitoria-decimo-cuarta` a `decimo-sexta`: Salto de numeración en el corpus (falta `disposicion-transitoria-decimo-quinta`).
-/

namespace LeyesEc.Fase7B.NivelB.LO_EmprendimientoEInnovacion

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (89/89 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-emprendimiento-e-innovacion"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 89
  , fechaVigenciaDesde := 20200228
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
  , "art-12-1"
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
  , "art-23-1"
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
  , "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda"
  , "disposicion-reformatoria-tercera"
  , "disposicion-reformatoria-cuarta"
  , "disposicion-reformatoria-quinta"
  , "disposicion-reformatoria-sexta"
  , "disposicion-reformatoria-septima"
  , "disposicion-reformatoria-octava"
  , "disposicion-reformatoria-novena"
  , "disposicion-reformatoria-decima"
  , "disposicion-reformatoria-decimo-primera"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima"
  , "disposicion-transitoria-octava"
  , "disposicion-transitoria-novena"
  , "disposicion-transitoria-decima"
  , "disposicion-transitoria-decimo-primera"
  , "disposicion-transitoria-decimo-segunda"
  , "disposicion-transitoria-decimo-tercera"
  , "disposicion-transitoria-decimo-cuarta"
  , "disposicion-transitoria-decimo-sexta"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

/-- Figuras jurídicas definidas en el Art. 3. -/
inductive FiguraDefinidaArt3 where
  | emprendimiento
  | innovacion
  | emprendedor
  | ecosistemaEmprendedor
  | culturaEmprendedora
  | capitalSemilla
  | capitalRiesgo
  | plataformaFondosColaborativos
  | sociedadAccionesSimplificadas
  | sociedadBeneficioInteresColectivo
  | acreedorDisidente
  | proveedorSuministroAsegurado
  deriving DecidableEq, Repr, BEq

/-- Los trece integrantes institucionales del CONEIN conforme al Art. 6 (incluyendo el literal `h` duplicado para Amazonía). -/
inductive MiembroCONEINArt6 where
  | presidenciaRepublica
  | ministerioProduccion
  | ministerioFinanzas
  | senescyt
  | comiteEconomiaPopularSolidaria
  | congope
  | ame
  | consejoConsultivo
  | camarasProduccion
  | iesPublicas
  | iesPrivadas
  | autoridadTurismo
  | consejoCircunscripcionAmazonica
  deriving DecidableEq, Repr, BEq

/-- Grupos y territorios prioritarios para líneas de crédito preferente (Art. 9 lit. b). -/
inductive GrupoPrioritarioCreditoArt9 where
  | mujeres
  | jovenes (edad : Anios)
  | movilidadHumana
  | zonaRural
  | regionInsular
  | zonaTerremoto2016
  | zonaFrontera
  | circunscripcionAmazonica
  | otroSolicitante
  deriving DecidableEq, Repr, BEq

/-- Sectores representados en el Consejo Consultivo (Art. 10). -/
inductive SectorConsejoConsultivoArt10 where
  | industrias
  | turismo
  | comercio
  | artesanal
  | economiaPopularSolidaria
  | bancaPublicaYPrivada
  | apoyoEmprendimientoInnovacion
  deriving DecidableEq, Repr, BEq

/-- Fases de la Bolsa de Emprendimiento (Art. 12.1). -/
inductive FaseBolsaEmprendimiento where
  | calificacionPotencialYPerfil
  | acompanamientoEInsercionMercado
  deriving DecidableEq, Repr, BEq

/-- Modalidad de facilitación inmobiliaria estatal (Art. 13). -/
inductive ModalidadInmuebleArt13 where
  | convenioIncubacionGratuita
  | arrendamientoPreferencialAceleradora
  deriving DecidableEq, Repr, BEq

/-- Tipo de adquirente de bienes/servicios de un emprendimiento inscrito en RNE (Art. 16). -/
inductive DeudorFacturaRNEArt16 where
  | sociedadNoInscritaRNE
  | entidadSectorPublico
  | emprendimientoInscritoRNE
  deriving DecidableEq, Repr, BEq

/-- Modalidades de financiamiento alternativo (Arts. 25, 26, 27). -/
inductive ModalidadFinanciamientoAlternativo where
  | capitalSemillaPrivado (mesesVidaProyecto : Meses)
  | capitalRiesgoPrivado
  | inversionAngel (participacionBps : PuntosBase) (controlFundador : Bool)
  deriving DecidableEq, Repr, BEq

/-- Etapas elegibles para inversión ángel (Art. 27). -/
inductive EtapaInversionAngelArt27 where
  | capitalSemilla
  | capitalInicio
  | capitalDesarrollo
  | crecimientoEInternacionalizacion
  deriving DecidableEq, Repr, BEq

/-- Superintendencias competentes para valoración de intangibles y reestructuración (Arts. 31, 47). -/
inductive SuperintendenciaControl where
  | scvs
  | seps
  | sb
  deriving DecidableEq, Repr, BEq

/-- Categorías de plataformas de fondos colaborativos o crowdfunding (Art. 34). -/
inductive CategoriaCrowdfundingArt34 where
  | donacion
  | recompensa
  | preCompra
  | inversionAcciones
  | financiamientoReembolsable
  deriving DecidableEq, Repr, BEq

/-- Tipo societario de promotor que capta mediante inversión en acciones (Art. 34). -/
inductive FormaSocietariaPromotor where
  | companiaAnonimaConstituida (accionesTransferibles : Bool)
  | sociedadAccionesSimplificadas
  | personaNatural
  | otraCompania
  deriving DecidableEq, Repr, BEq

/-- Conductas sujetas a prohibición bajo el Art. 39 en plataformas de crowdfunding. -/
inductive ConductaPlataformaArt39 where
  | administrarDirectamenteRecursos
  | asegurarCumplimientoProyecto
  | otorgarPrestamosAClientes
  | recibirFondosSinAceptacionTerminos
  | sorteosOJuegosDeAzar
  | trasladarFondosSinAutorizacion
  | destacarProyectoArbitrariamente (criterioObjetivo : Bool)
  | intermediarTransparentemente
  deriving DecidableEq, Repr, BEq

/-- Resultado de verificación de proyecto en crowdfunding (Art. 43). -/
inductive DecisionFondosCrowdfundingArt43 where
  | liberarAlPromotor
  | revertirAlInversor
  | esperarResolucion
  deriving DecidableEq, Repr, BEq

/-- Fases del procedimiento administrativo de reestructuración de emprendimientos (Art. 46). -/
inductive FaseReestructuracionArt46 where
  | inicialPeticionYCalificacion
  | negociacion
  | ejecucionAcuerdo
  deriving DecidableEq, Repr, BEq

/-- Relación de un presunto acreedor con el emprendimiento en reestructuración (Art. 48). -/
inductive VinculoAcreedorArt48 where
  | acreedorExterno
  | institucionPublica
  | accionistaMayor50 (porcentajeBps : PuntosBase) (aniosDesdeSalida : Anios)
  | administradorOControlInterno (aniosDesdeCese : Anios)
  | conyugeOFamiliar (gradoConsanguinidad : Nat) (gradoAfinidad : Nat)
  deriving DecidableEq, Repr, BEq

/-- Actos durante la protección financiera concursal (Arts. 50 y 51). -/
inductive ActoDuranteProteccionArt50_51 where
  | gravarOEnajenarFueraGiro
  | constituirOParticiparFideicomiso
  | modificarEstatutosOTransferirCapital
  | operacionOrdinariaAutorizada
  deriving DecidableEq, Repr, BEq

/-- Especies de compañías de comercio reconocidas en el Art. 2 reformado de la Ley de Compañías (DR2). -/
inductive EspecieCompaniaDR2 where
  | nombreColectivo
  | comanditaSimpleYDivididaPorAcciones
  | responsabilidadLimitada
  | anonima
  | sociedadPorAccionesSimplificada
  | economiaMixta
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt9PoliticasLineamientos : FormalisationBoundary :=
  { unidadId := "art-9"
  , conceptoIndeterminado :=
      "Alineación estratégica al Plan Nacional de Desarrollo y criterios de prioridad crediticia"
  , motivoAbstencion :=
      "La formulación de directrices macroeconómicas y alineación al Plan Nacional de Desarrollo requiere discrecionalidad de política pública; solo el rango etario joven (18-35 años) es determinista."
  , autoridadInterprete :=
      "Consejo Nacional para el Emprendimiento e Innovación (CONEIN)"
  }

def fronteraArt12_1PotencialMercado : FormalisationBoundary :=
  { unidadId := "art-12-1"
  , conceptoIndeterminado :=
      "Potencial de mercado y evaluación del perfil emprendedor"
  , motivoAbstencion :=
      "La calificación de viabilidad comercial y perfil emprendedor de trabajos de titulación depende de rúbricas cualitativas emitidas por el Comité de Calificación y Acompañamiento."
  , autoridadInterprete :=
      "Comité de Calificación y Acompañamiento de la Bolsa de Emprendimiento (SENESCYT)"
  }

def fronteraArt13PrecioPreferencial : FormalisationBoundary :=
  { unidadId := "art-13"
  , conceptoIndeterminado :=
      "Arrendamiento a precio preferencial para centros de apoyo o aceleradoras"
  , motivoAbstencion :=
      "La ley no fija un porcentaje de descuento ni canon máximo para el precio preferencial inmobiliario; solo la regla de no afectación por clausura de terceros es determinista."
  , autoridadInterprete :=
      "Ente rector de la gestión inmobiliaria del sector público"
  }

def fronteraArt19MallasCurriculares : FormalisationBoundary :=
  { unidadId := "art-19"
  , conceptoIndeterminado :=
      "Contenidos y criterios de evaluación de formación orientados al espíritu emprendedor e innovador"
  , motivoAbstencion :=
      "La definición pedagógica de competencias (ética, liderazgo, creatividad, toma de riesgos calculados) corresponde a mallas curriculares reglamentarias."
  , autoridadInterprete :=
      "Ministerio de Educación, SENESCYT, CONEIN y SETEC/SECAP"
  }

def fronteraArt21EstandaresTitulacion : FormalisationBoundary :=
  { unidadId := "art-21"
  , conceptoIndeterminado :=
      "Estándares mínimos para planes de negocios o proyectos de emprendimiento como modalidad de titulación"
  , motivoAbstencion :=
      "La determinación de carreras habilitadas y estándares académicos mínimos corresponde a normativa de SENESCYT y de las Instituciones de Educación."
  , autoridadInterprete :=
      "SENESCYT, Consejo de Educación Superior e Instituciones de Educación"
  }

def fronteraArt23EvaluacionCACES : FormalisationBoundary :=
  { unidadId := "art-23"
  , conceptoIndeterminado :=
      "Ponderación del componente de emprendimiento e innovación en la acreditación de IES"
  , motivoAbstencion :=
      "El peso específico e indicadores de evaluación institucional los fija el CACES en sus modelos de acreditación."
  , autoridadInterprete :=
      "Consejo de Aseguramiento de la Calidad de la Educación Superior (CACES)"
  }

def fronteraArt29CondicionesFavorablesBanca : FormalisationBoundary :=
  { unidadId := "art-29"
  , conceptoIndeterminado :=
      "Condiciones favorables en plazo, tasa y períodos de gracia para crédito de emprendimiento"
  , motivoAbstencion :=
      "Las tasas diferenciales, plazos y períodos de gracia los regula dinámicamente la Junta de Política y Regulación Financiera."
  , autoridadInterprete :=
      "Junta de Política y Regulación Financiera y Banca Pública"
  }

def fronteraArt30ParametrosGarantiaIntangible : FormalisationBoundary :=
  { unidadId := "art-30"
  , conceptoIndeterminado :=
      "Parámetros para calificar activos intangibles protegidos como garantías adecuadas"
  , motivoAbstencion :=
      "La metodología financiera de aceptación y castigo de garantías intangibles corresponde a regulación secundaria de la JPRF."
  , autoridadInterprete :=
      "Junta de Política y Regulación Financiera (JPRF)"
  }

def fronteraArt40CriteriosObjetivosCrowdfunding : FormalisationBoundary :=
  { unidadId := "art-40"
  , conceptoIndeterminado :=
      "Criterios de análisis homogéneos y no discriminatorios para clasificar proyectos"
  , motivoAbstencion :=
      "La ponderación sectorial, de finalidad y localización es definida por cada plataforma sin que la ley fije una fórmula única."
  , autoridadInterprete :=
      "Superintendencia de Compañías, Valores y Seguros y operadores de plataformas"
  }

def fronteraArt44ModalidadesLaborales : FormalisationBoundary :=
  { unidadId := "art-44"
  , conceptoIndeterminado :=
      "Modalidad contractual especial, jornada parcial, duración y forma de cálculo remunerativo del trabajo emprendedor"
  , motivoAbstencion :=
      "La ley delega al ente rector del trabajo la creación normativa de la modalidad contractual; solo la prohibición de trabajo infantil es absoluta y determinista."
  , autoridadInterprete :=
      "Ministerio rector del Trabajo"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 3
def antiguedadMaxEmprendimientoAniosArt3 : Anios := ⟨5⟩

def cumpleAntiguedadEmprendimientoArt3 (antiguedad : Anios) : Bool :=
  decide (antiguedad.valor < antiguedadMaxEmprendimientoAniosArt3.valor)

def esDefinicionLegalArt3 (f : FiguraDefinidaArt3) : Bool :=
  match f with
  | .emprendimiento => true
  | .innovacion => true
  | .emprendedor => true
  | .ecosistemaEmprendedor => true
  | .culturaEmprendedora => true
  | .capitalSemilla => true
  | .capitalRiesgo => true
  | .plataformaFondosColaborativos => true
  | .sociedadAccionesSimplificadas => true
  | .sociedadBeneficioInteresColectivo => true
  | .acreedorDisidente => true
  | .proveedorSuministroAsegurado => true

-- Art. 6 y Art. 7
def tieneVotoDirimenteCONEINArt6 (m : MiembroCONEINArt6) : Bool :=
  match m with
  | .presidenciaRepublica => true
  | _ => false

def requiereRangoViceministroDelegadoArt6 (m : MiembroCONEINArt6) : Bool :=
  match m with
  | .ministerioProduccion => true
  | .ministerioFinanzas => true
  | _ => false

def resolucionCONEINVinculanteArt6 (aprobadaPorCONEIN : Bool) : Bool :=
  aprobadaPorCONEIN

def convocadoExternoTieneVotoArt6 (_tieneDerechoVoz : Bool) : Bool :=
  false

def designaSecretariaTecnicaArt7 (m : MiembroCONEINArt6) : Bool :=
  match m with
  | .presidenciaRepublica => true
  | _ => false

-- Art. 8
def frecuenciaOrdinariaCONEINMesesArt8 : Meses := ⟨2⟩

def esReunionOrdinariaCONEINEnPlazoArt8 (mesesDesdeUltima : Meses) : Bool :=
  decide (mesesDesdeUltima.valor ≤ frecuenciaOrdinariaCONEINMesesArt8.valor)

def puedeConvocarExtraordinariaCONEINArt8 (requerida : Bool) : Bool :=
  requerida

-- Art. 9 y Art. 10
def edadMinimaJovenArt9 : Anios := ⟨18⟩
def edadMaximaJovenArt9 : Anios := ⟨35⟩

def esJovenPrioritarioArt9 (edad : Anios) : Bool :=
  decide (edadMinimaJovenArt9.valor ≤ edad.valor && edad.valor ≤ edadMaximaJovenArt9.valor)

def esGrupoPrioritarioCreditoArt9 (g : GrupoPrioritarioCreditoArt9) : Bool :=
  match g with
  | .mujeres => true
  | .jovenes edad => esJovenPrioritarioArt9 edad
  | .movilidadHumana => true
  | .zonaRural => true
  | .regionInsular => true
  | .zonaTerremoto2016 => true
  | .zonaFrontera => true
  | .circunscripcionAmazonica => true
  | .otroSolicitante => false

def sectorEnConsejoConsultivoArt10 (s : SectorConsejoConsultivoArt10) : Bool :=
  match s with
  | .industrias => true
  | .turismo => true
  | .comercio => true
  | .artesanal => true
  | .economiaPopularSolidaria => true
  | .bancaPublicaYPrivada => true
  | .apoyoEmprendimientoInnovacion => true

def recomendacionConsultivoEsVinculanteArt10 (_emitida : Bool) : Bool :=
  false

-- Art. 11
def horizonteEstrategiaAniosArt11 : Anios := ⟨5⟩
def periodicidadActualizacionEstrategiaAniosArt11 : Anios := ⟨1⟩

def estrategiaDentroHorizonteArt11 (anioPlan : Anios) : Bool :=
  decide (periodicidadActualizacionEstrategiaAniosArt11.valor ≤ anioPlan.valor &&
          anioPlan.valor ≤ horizonteEstrategiaAniosArt11.valor)

-- Art. 12 (RNE) y Art. 12.1 (Bolsa de Emprendimiento)
def topeTrabajadoresExclusivoArt12 : Nat := 49
def topeVentasExclusivoArt12 : DolaresUSD := ⟨1000000⟩

def cumpleRequisitosRNEArt12
    (antiguedad : Anios) (trabajadores : Nat) (ventasUSD : DolaresUSD) : Bool :=
  cumpleAntiguedadEmprendimientoArt3 antiguedad &&
  decide (trabajadores < topeTrabajadoresExclusivoArt12) &&
  decide (ventasUSD.valor < topeVentasExclusivoArt12.valor)

def aplicaCategoriaMujerMigranteRetornadaArt12
    (esMujer esMigranteRetornada cumpleRNE : Bool) : Bool :=
  esMujer && esMigranteRetornada && cumpleRNE

def faseBolsaHabilitaRNEArt12_1
    (fase : FaseBolsaEmprendimiento) (aprobadoComite obtuvoFinanciamiento : Bool) : Bool :=
  match fase with
  | .calificacionPotencialYPerfil => false
  | .acompanamientoEInsercionMercado => aprobadoComite && obtuvoFinanciamiento

-- Art. 13, Art. 14, Art. 15
def sancionPerjudicaTercerosArt13
    (mismoEstablecimiento : Bool) (esMismoInfractor : Bool) : Bool :=
  mismoEstablecimiento && esMismoInfractor

def modalidadInmueblePermitidaArt13 (m : ModalidadInmuebleArt13) (esGadOInstitucionPublica : Bool) : Bool :=
  match m with
  | .convenioIncubacionGratuita => esGadOInstitucionPublica
  | .arrendamientoPreferencialAceleradora => true

def periodicidadGuiaNacionalMesesArt14 : Meses := ⟨6⟩

def guiaNacionalActualizadaEnPlazoArt14 (mesesDesdeUltima : Meses) : Bool :=
  decide (mesesDesdeUltima.valor ≤ periodicidadGuiaNacionalMesesArt14.valor)

def periodicidadEstrategiaExteriorMesesArt15 : Meses := ⟨12⟩
def periodicidadInformeExteriorMesesArt15 : Meses := ⟨6⟩

def reportesComercioExteriorAlDiaArt15
    (inscritoRNE : Bool) (mesesEstrategia mesesInforme : Meses) : Bool :=
  inscritoRNE &&
  decide (mesesEstrategia.valor ≤ periodicidadEstrategiaExteriorMesesArt15.valor) &&
  decide (mesesInforme.valor ≤ periodicidadInformeExteriorMesesArt15.valor)

-- Art. 16 (Pago de facturas RNE en 30 días)
def plazoMaximoPagoRNEArt16 : Dias := ⟨30⟩
def diaInicioMoraArt16 : Dias := ⟨31⟩

def sujetoPlazo30DiasArt16 (emisorInscritoRNE : Bool) (deudor : DeudorFacturaRNEArt16) : Bool :=
  emisorInscritoRNE &&
  match deudor with
  | .sociedadNoInscritaRNE => true
  | .entidadSectorPublico => false
  | .emprendimientoInscritoRNE => false

def dentroPlazoPagoRNEArt16 (diaPago : Dias) : Bool :=
  decide (diaPago.valor ≤ plazoMaximoPagoRNEArt16.valor)

def estaEnMoraFacturaRNEArt16 (diaPago : Dias) : Bool :=
  decide (diaInicioMoraArt16.valor ≤ diaPago.valor)

def diasMoraFacturaRNEArt16 (diaPago : Dias) : Dias :=
  ⟨diaPago.valor - plazoMaximoPagoRNEArt16.valor⟩

def interesMoraRNEArt16
    (saldoInsoluto : CentavosUSD) (tasaActivaBCE : PuntosBase)
    (diaPago baseDiasAnuales : Dias) : CentavosUSD :=
  if estaEnMoraFacturaRNEArt16 diaPago then
    ⟨aplicarPuntosBaseProrrateo saldoInsoluto.valor tasaActivaBCE
      (diasMoraFacturaRNEArt16 diaPago).valor baseDiasAnuales.valor⟩
  else ⟨0⟩

-- Art. 17
def franjaFronteraKmArt17 : Nat := 40

def enRegimenPreferencialTerritorialArt17
    (enCantonOParroquiaRural : Bool) (distanciaFronteraKm : Nat) (enAmazonia : Bool) : Bool :=
  enAmazonia || (enCantonOParroquiaRural && decide (distanciaFronteraKm ≤ franjaFronteraKmArt17))

-- Art. 21 y Art. 23.1
def esAlternativaTitulacionValidaArt21
    (aprobadoInstitucionEducativa cumpleEstandaresSenescyt : Bool) : Bool :=
  aprobadoInstitucionEducativa && cumpleEstandaresSenescyt

def prioridadCentroEmprendimientoArt23_1
    (esCarreraAfin esBeneficiarioBDH : Bool) : Bool :=
  esCarreraAfin && esBeneficiarioBDH

-- Art. 24, Art. 25, Art. 26, Art. 27, Art. 28, Art. 30, Art. 31
def tieneAccesoInmediatoServiciosArt24 (inscritoRNE : Bool) : Bool :=
  inscritoRNE

def antiguedadMaxCapitalSemillaMesesArt25 : Meses := ⟨24⟩

def elegibleCapitalSemillaPrivadoArt25 (mesesVidaProyecto : Meses) : Bool :=
  decide (mesesVidaProyecto.valor ≤ antiguedadMaxCapitalSemillaMesesArt25.valor)

def constituyeDeudaBancariaTradicionalArt26 (m : ModalidadFinanciamientoAlternativo) : Bool :=
  match m with
  | .capitalSemillaPrivado _ => false
  | .capitalRiesgoPrivado => false
  | .inversionAngel _ _ => false

def topeParticipacionAngelBpsArt27 : PuntosBase := ⟨4900⟩

def inversionAngelValidaArt27
    (_etapa : EtapaInversionAngelArt27) (participacionInversor : PuntosBase) (controlFundador : Bool) : Bool :=
  controlFundador && decide (participacionInversor.valor ≤ topeParticipacionAngelBpsArt27.valor)

def fondoCapitalInversionValidaArt28 (soloActivosElegibles regulaJPRF : Bool) : Bool :=
  soloActivosElegibles && regulaJPRF

def garantiaIntangiblePropuestaValidaArt30 (intangibleProtegidoNacionalmente : Bool) : Bool :=
  intangibleProtegidoNacionalmente

def companiaValoradoraHabilitadaArt31
    (constituidaSCVS : Bool) (registroEntidad : SuperintendenciaControl) : Bool :=
  constituidaSCVS &&
  match registroEntidad with
  | .sb => true
  | .scvs => true
  | .seps => true

-- Art. 32 - Art. 43 (Fondos colaborativos o crowdfunding)
def esOperacionCrowdfundingArt32 (tienePromotor tieneInversor usaPlataformaInternet : Bool) : Bool :=
  tienePromotor && tieneInversor && usaPlataformaInternet

def requiereRegistroPublicoSCVSArt33 (cat : CategoriaCrowdfundingArt34) : Bool :=
  match cat with
  | .inversionAcciones => true
  | .financiamientoReembolsable => true
  | .donacion => false
  | .recompensa => false
  | .preCompra => false

def promotorValidoParaCategoriaArt34
    (cat : CategoriaCrowdfundingArt34) (forma : FormaSocietariaPromotor) : Bool :=
  match cat with
  | .inversionAcciones =>
      match forma with
      | .companiaAnonimaConstituida accionesTransferibles => accionesTransferibles
      | _ => false
  | _ => true

def cumpleRequisitosPlataformaArt35
    (personaJuridicaSCVS objetoIntermediacion tieneUrlYCorreo tieneTerminosYPrivacidad : Bool) : Bool :=
  personaJuridicaSCVS && objetoIntermediacion && tieneUrlYCorreo && tieneTerminosYPrivacidad

def servicioPermitidoPlataformaArt36 (criterioBusquedaObjetivo : Bool) : Bool :=
  criterioBusquedaObjetivo

def usoFondosTercerosPermitidoArt37 (paraGastosOInversionesPropias : Bool) : Bool :=
  !paraGastosOInversionesPropias

def periodicidadReporteRNETriMesesArt38 : Meses := ⟨3⟩

def reporteRNEPlataformaEnPlazoArt38
    (mesesDesdeUltimoReporte : Meses) (cumpleLAFT cuentaExclusivaPromotor : Bool) : Bool :=
  cumpleLAFT && cuentaExclusivaPromotor &&
  decide (mesesDesdeUltimoReporte.valor ≤ periodicidadReporteRNETriMesesArt38.valor)

def conductaPlataformaProhibidaArt39 (c : ConductaPlataformaArt39) : Bool :=
  match c with
  | .administrarDirectamenteRecursos => true
  | .asegurarCumplimientoProyecto => true
  | .otorgarPrestamosAClientes => true
  | .recibirFondosSinAceptacionTerminos => true
  | .sorteosOJuegosDeAzar => true
  | .trasladarFondosSinAutorizacion => true
  | .destacarProyectoArbitrariamente criterioObjetivo => !criterioObjetivo
  | .intermediarTransparentemente => false

def personaNaturalPuedeOperarPlataformaArt39 (_ejerceComercioHabitual : Bool) : Bool :=
  false

def clasificacionImplicaGarantiaORiesgoArt40 (_clasificadoObjetivamente : Bool) : Bool :=
  false

def topeRecaudacionProyectoSBUArt41 : SBU := ⟨1000⟩
def maxPlataformasSimultaneasArt41 : Nat := 1

def recaudacionProyectoValidaArt41
    (_cat : CategoriaCrowdfundingArt34) (usaSistemaFinanciero : Bool)
    (montoRecaudado : SBU) (plataformasSimultaneas : Nat) : Bool :=
  usaSistemaFinanciero &&
  decide (montoRecaudado.cantidad ≤ topeRecaudacionProyectoSBUArt41.cantidad) &&
  decide (plataformasSimultaneas == maxPlataformasSimultaneasArt41)

def plazoMaxPublicacionMesesArt42 : Meses := ⟨6⟩

def proyectoDentroPlazoRecaudacionArt42 (mesesPublicado : Meses) : Bool :=
  decide (mesesPublicado.valor ≤ plazoMaxPublicacionMesesArt42.valor)

def plazoLiberacionReversionDiasHabilesArt43 : Dias := ⟨5⟩

def ordenCrowdfundingEnPlazoArt43
    (condicionesCumplidas plazoVencido estipulacionContrariaReversion : Bool)
    (diasHabilesTranscurridos : Dias) : Option DecisionFondosCrowdfundingArt43 :=
  if !decide (diasHabilesTranscurridos.valor ≤ plazoLiberacionReversionDiasHabilesArt43.valor) then
    none
  else if condicionesCumplidas then
    some .liberarAlPromotor
  else if plazoVencido && !estipulacionContrariaReversion then
    some .revertirAlInversor
  else
    some .esperarResolucion

-- Art. 44 y Art. 45 (Trabajo emprendedor e IESS)
def actividadEmprendimientoPermitidaArt44 (implicaTrabajoInfantilOExplotacion : Bool) : Bool :=
  !implicaTrabajoInfantilOExplotacion

def diaInicioBeneficiosIESSArt45 : Dias := ⟨1⟩
def umbralLiquidacionAnualAniosArt45 : Anios := ⟨1⟩

def tieneDerechoBeneficiosIESSArt45
    (contratoSuscrito afiliadoIESS : Bool) (diaRelacion : Dias) : Bool :=
  contratoSuscrito && afiliadoIESS && decide (diaInicioBeneficiosIESSArt45.valor ≤ diaRelacion.valor)

def liquidaProporcionalCodigoTrabajoArt45 (aniosServicio : Anios) : Bool :=
  decide (aniosServicio.valor < umbralLiquidacionAnualAniosArt45.valor)

-- Art. 46 - Art. 57 (Reestructuración de emprendimientos)
def elegibleReestructuracionArt46
    (antiguedad : Anios) (esPersonaJuridica bajoControlSuperintendencia declaradaEnDisolucion : Bool) : Bool :=
  cumpleAntiguedadEmprendimientoArt3 antiguedad &&
  esPersonaJuridica &&
  bajoControlSuperintendencia &&
  !declaradaEnDisolucion

def superintendenciaCompetenteArt47 (esSectorEPS : Bool) : SuperintendenciaControl :=
  if esSectorEPS then .seps else .scvs

def costoEntidadColaboradoraPagaEmprendimientoArt47 (designada : Bool) : Bool :=
  designada

def umbralAccionistaVinculadoBpsArt48 : PuntosBase := ⟨5000⟩
def ventanaInhabilidadAniosArt48 : Anios := ⟨1⟩
def gradoConsanguinidadMaxArt48 : Nat := 4
def gradoAfinidadMaxArt48 : Nat := 2
def sancionInhabilitacionAniosArt48 : Anios := ⟨5⟩

def acreedorPermitidoArt48 (v : VinculoAcreedorArt48) : Bool :=
  match v with
  | .acreedorExterno => true
  | .institucionPublica => true
  | .accionistaMayor50 porcentajeBps aniosDesdeSalida =>
      !(decide (umbralAccionistaVinculadoBpsArt48.valor < porcentajeBps.valor) &&
        decide (aniosDesdeSalida.valor ≤ ventanaInhabilidadAniosArt48.valor))
  | .administradorOControlInterno aniosDesdeCese =>
      !decide (aniosDesdeCese.valor ≤ ventanaInhabilidadAniosArt48.valor)
  | .conyugeOFamiliar gradoConsang gradoAfin =>
      !(decide (gradoConsang ≤ gradoConsanguinidadMaxArt48) ||
        decide (gradoAfin ≤ gradoAfinidadMaxArt48))

def exentoGarantiaFacilidadesPublicasArt48 (esMateriaTributaria : Bool) : Bool :=
  !esMateriaTributaria

def puedeResolicitarTrasTerminacionArt48
    (huboInclusionUOmitidoContable : Bool) (aniosTranscurridos : Anios) : Bool :=
  if !huboInclusionUOmitidoContable then true
  else decide (sancionInhabilitacionAniosArt48.valor ≤ aniosTranscurridos.valor)

def razonSocialEnReestructuracionArt49 (admitidaFaseInicial : Bool) (razonSocial : String) : String :=
  if admitidaFaseInicial then razonSocial ++ " en reestructuración" else razonSocial

def acreedorPasaUltimaPrelacionArt50 (enProteccionConcursal planteoAccionJudicial : Bool) : Bool :=
  enProteccionConcursal && planteoAccionJudicial

def actoRestringidoPermitidoArt51
    (acto : ActoDuranteProteccionArt50_51) (autorizacionSuperintendencia : Bool) : Bool :=
  match acto with
  | .operacionOrdinariaAutorizada => true
  | _ => autorizacionSuperintendencia

def plazoMaxNegociacionDiasArt52 : Dias := ⟨120⟩
def minAcreedoresAmpliacionArt52 : Nat := 2
def umbralPasivoAmpliacionBpsArt52 : PuntosBase := ⟨5000⟩
def umbralPasivoCertificadoExtincionBpsArt52 : PuntosBase := ⟨5000⟩

def negociacionEnPlazoBaseArt52 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoMaxNegociacionDiasArt52.valor)

def ampliacionNegociacionValidaArt52
    (pedidoEmprendedor : Bool) (acreedoresSolicitantes : Nat) (pasivoRepresentado : PuntosBase) : Bool :=
  pedidoEmprendedor &&
  decide (minAcreedoresAmpliacionArt52 ≤ acreedoresSolicitantes) &&
  decide (umbralPasivoAmpliacionBpsArt52.valor ≤ pasivoRepresentado.valor)

def certificadoExtincionConPagoValidoArt52
    (requierePago : Bool) (pasivoAprobante : PuntosBase) : Bool :=
  if !requierePago then true
  else decide (umbralPasivoCertificadoExtincionBpsArt52.valor < pasivoAprobante.valor)

def imposibilidadPorFaltaProveedorArt53
    (todosProveedoresSuministroSuscriben : Bool) : Bool :=
  !todosProveedoresSuministroSuscriben

def puedeAccederDocumentacionArt54
    (esInfoPublica aceptoParticipar firmoConfidencialidad : Bool) : Bool :=
  esInfoPublica || aceptoParticipar || firmoConfidencialidad

def minAcreedoresAcuerdoArt55 : Nat := 2
def umbralPasivoAcuerdoBpsArt55 : PuntosBase := ⟨5000⟩

def acuerdoReestructuracionValidoArt55
    (firmaEmprendedor : Bool) (acreedoresFirmantes : Nat) (pasivoNegociacion : PuntosBase) : Bool :=
  firmaEmprendedor &&
  decide (minAcreedoresAcuerdoArt55 ≤ acreedoresFirmantes) &&
  decide (umbralPasivoAcuerdoBpsArt55.valor < pasivoNegociacion.valor)

def aprobadoPorMayoriaPresentesArt55
    (votosAFavorPresentes totalPresentes : Nat) : Bool :=
  totalPresentes > 0 && decide (totalPresentes < 2 * votosAFavorPresentes)

def puedeReformarAcuerdoArt55
    (pasivoReformante pasivoFirmaOriginal : PuntosBase) : Bool :=
  decide (pasivoFirmaOriginal.valor ≤ pasivoReformante.valor)

def tratoAcreedorValidoArt56 (tratoEquitativoMismaClase consintioTratoDistinto : Bool) : Bool :=
  tratoEquitativoMismaClase || consintioTratoDistinto

def umbralOposicionTerminacionBpsArt57 : PuntosBase := ⟨5000⟩
def umbralTerminacionAnticipadaBpsArt57 : PuntosBase := ⟨5000⟩

def procedeTerminacionNormalArt57
    (acuerdoCumplido : Bool) (pasivoOpositor : PuntosBase) : Bool :=
  acuerdoCumplido && !decide (umbralOposicionTerminacionBpsArt57.valor ≤ pasivoOpositor.valor)

def procedeSolicitudTerminacionAnticipadaArt57
    (solicitaEmprendedorOEntidadColab : Bool) (pasivoAcreedoresSolicitantes : PuntosBase) : Bool :=
  solicitaEmprendedorOEntidadColab ||
  decide (umbralTerminacionAnticipadaBpsArt57.valor < pasivoAcreedoresSolicitantes.valor)

-- Disposiciones Reformatorias
def minSociosContratoCompaniaDR1 : Nat := 1

def contratoCompaniaValidoDR1 (numSocios : Nat) : Bool :=
  decide (minSociosContratoCompaniaDR1 ≤ numSocios)

def especieCompaniaReconocidaDR2 (e : EspecieCompaniaDR2) : Bool :=
  match e with
  | .nombreColectivo => true
  | .comanditaSimpleYDivididaPorAcciones => true
  | .responsabilidadLimitada => true
  | .anonima => true
  | .sociedadPorAccionesSimplificada => true
  | .economiaMixta => true

def habilitadaParaComercioDR3
    (especie : EspecieCompaniaDR2) (inscritaRegistroMercantil inscritaSCVS publicadaWebSCVS : Bool) : Bool :=
  match especie with
  | .sociedadPorAccionesSimplificada => inscritaSCVS && publicadaWebSCVS
  | _ => inscritaRegistroMercantil

def minSociosCiaLtdaDR4 : Nat := 2

def constitucionCiaLtdaValidaDR4 (numSocios : Nat) (denominacionNoConfundible : Bool) : Bool :=
  decide (minSociosCiaLtdaDR4 ≤ numSocios) && denominacionNoConfundible

def puedeUsarSiglasBICComanditaDR6 (adoptoCategoriaBIC : Bool) : Bool :=
  adoptoCategoriaBIC

def bajoVigilanciaSCVS_DR7 (e : EspecieCompaniaDR2) : Bool :=
  match e with
  | .sociedadPorAccionesSimplificada => true
  | .responsabilidadLimitada => true
  | .anonima => true
  | .comanditaSimpleYDivididaPorAcciones => true
  | .economiaMixta => true
  | .nombreColectivo => false

def aplicaNormativaEmergenciaBancaPublicaDR10
    (zonaEnEmergencia esMicrocreditoProductivoOComercial : Bool) : Bool :=
  zonaEnEmergencia && esMicrocreditoProductivoOComercial

def puedeConformarFondoGarantiasDR11 (autorizadoPorActoAdmin cumpleRequisitosYEvaluacion : Bool) : Bool :=
  autorizadoPorActoAdmin && cumpleRequisitosYEvaluacion

-- Disposiciones Generales
def regimenSancionServidorDG1 (incumplioLey : Bool) : Bool :=
  incumplioLey

def garantizaBeneficiosPlataformaDG2 (cumpleParametrosLey : Bool) : Bool :=
  cumpleParametrosLey

-- Disposiciones Transitorias y Final
def plazoTransitoria90Dias : Dias := ⟨90⟩

def cumplePlazoTransitorio90Dias (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoTransitoria90Dias.valor)

def plazoReestructuraManabiEsmeraldasDT8 : Dias := ⟨365⟩
def vigenciaDT8Anios : Anios := ⟨2⟩

def exoneradoBuroCreditoManabiEsmeraldasDT8
    (domiciliadoManabiOEsmeraldas alDiaOReestructurado : Bool)
    (diasReestructura : Dias) (aniosDesdePublicacion : Anios) : Bool :=
  domiciliadoManabiOEsmeraldas &&
  alDiaOReestructurado &&
  decide (diasReestructura.valor ≤ plazoReestructuraManabiEsmeraldasDT8.valor) &&
  decide (aniosDesdePublicacion.valor ≤ vigenciaDT8Anios.valor)

def plazoVentanillaUnicaDT12 : Dias := ⟨180⟩

def verificacionVentanillaUnicaEnPlazoDT12 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoVentanillaUnicaDT12.valor)

def periodicidadInformeAsambleaMesesDT13 : Meses := ⟨6⟩
def duracionSeguimientoAniosDT13 : Anios := ⟨3⟩

def seguimientoAsambleaEnReglaDT13
    (mesesEntreInformes : Meses) (anioVigencia : Anios) : Bool :=
  decide (mesesEntreInformes.valor ≤ periodicidadInformeAsambleaMesesDT13.valor) &&
  decide (anioVigencia.valor ≤ duracionSeguimientoAniosDT13.valor)

def fechaVigenciaLOEI_DFU : FechaCalendario := ⟨2020, 2, 28⟩

def leyVigenteEnFechaDFU (f : FechaCalendario) : Bool :=
  fechaLe fechaVigenciaLOEI_DFU f

-- ============================================================================
-- 5. Clasificación exhaustiva 89/89 en el orden exacto del corpus
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto y ámbito declarativo: fomento al emprendimiento, innovación y desarrollo tecnológico en todas las formas de economía."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .no_operativa
    , resumen := "Objetivos programáticos de la Ley (marco interinstitucional, simplificación, competitividad y sinergia educativa)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-3"
    , categoria := .definicion
    , resumen := "Doce definiciones legales; fija la antigüedad menor a 5 años para calificar un emprendimiento."
    , funcionesAsociadas := ["FiguraDefinidaArt3", "esDefinicionLegalArt3", "cumpleAntiguedadEmprendimientoArt3"] }
  , { unidadId := "art-4"
    , categoria := .no_operativa
    , resumen := "Principios rectores: articulación, desarrollo económico, celeridad, transparencia y formación integral."
    , funcionesAsociadas := [] }
  , { unidadId := "art-5"
    , categoria := .no_operativa
    , resumen := "Obligaciones generales del Estado para apoyar el emprendimiento, simplificar trámites y asignar recursos."
    , funcionesAsociadas := [] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Creación y conformación de 13 miembros del CONEIN, voto dirimente presidencial, rango de viceministro, carácter vinculante y voz externa."
    , funcionesAsociadas := ["MiembroCONEINArt6", "tieneVotoDirimenteCONEINArt6", "requiereRangoViceministroDelegadoArt6", "resolucionCONEINVinculanteArt6", "convocadoExternoTieneVotoArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Secretaría Técnica del CONEIN designada por la Presidencia de la República."
    , funcionesAsociadas := ["designaSecretariaTecnicaArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Periodicidad bimestral (2 meses) de sesiones ordinarias del CONEIN y convocatoria a extraordinarias."
    , funcionesAsociadas := ["esReunionOrdinariaCONEINEnPlazoArt8", "puedeConvocarExtraordinariaCONEINArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_mixta
    , resumen := "Atribuciones del CONEIN; regla determinista para rango joven (18-35 años) y grupos prioritarios, combinada con política crediticia abierta."
    , funcionesAsociadas := ["esJovenPrioritarioArt9", "esGrupoPrioritarioCreditoArt9", "fronteraArt9PoliticasLineamientos"] }
  , { unidadId := "art-10"
    , categoria := .regla_mixta
    , resumen := "Consejo Consultivo de Emprendimiento e Innovación: integración sectorial y recomendaciones asesoras no vinculantes."
    , funcionesAsociadas := ["sectorEnConsejoConsultivoArt10", "recomendacionConsultivoEsVinculanteArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Estrategia Nacional de Emprendimiento e Innovación con horizonte de 5 años y actualización anual."
    , funcionesAsociadas := ["estrategiaDentroHorizonteArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Registro Nacional de Emprendimiento (RNE): <5 años, <49 trabajadores, <1.000.000 USD y categoría especial para mujeres migrantes retornadas."
    , funcionesAsociadas := ["cumpleRequisitosRNEArt12", "aplicaCategoriaMujerMigranteRetornadaArt12"] }
  , { unidadId := "art-12-1"
    , categoria := .regla_mixta
    , resumen := "Bolsa de Emprendimiento (SENESCYT): fases de calificación (estándar abierto) y acompañamiento que habilitan acceso al RNE."
    , funcionesAsociadas := ["FaseBolsaEmprendimiento", "faseBolsaHabilitaRNEArt12_1", "fronteraArt12_1PotencialMercado"] }
  , { unidadId := "art-13"
    , categoria := .regla_mixta
    , resumen := "Facilitación de inmuebles públicos para incubación gratuita o arrendamiento preferencial; la sanción a un emprendimiento no afecta a terceros."
    , funcionesAsociadas := ["sancionPerjudicaTercerosArt13", "modalidadInmueblePermitidaArt13", "fronteraArt13PrecioPreferencial"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Guía Nacional para Emprendedores a cargo de la Secretaría Técnica del CONEIN con actualización semestral (6 meses)."
    , funcionesAsociadas := ["guiaNacionalActualizadaEnPlazoArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Promoción comercial exterior para inscritos en RNE: estrategia anual (12 meses) e informe semestral (6 meses) al CONEIN."
    , funcionesAsociadas := ["reportesComercioExteriorAlDiaArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Pago de facturas de emprendimientos RNE a sociedades no RNE en máximo 30 días; mora desde día 31 con tasa activa legal BCE."
    , funcionesAsociadas := ["sujetoPlazo30DiasArt16", "dentroPlazoPagoRNEArt16", "estaEnMoraFacturaRNEArt16", "diasMoraFacturaRNEArt16", "interesMoraRNEArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Régimen de atención preferencial territorial en franja de 40 km de frontera y circunscripción territorial amazónica."
    , funcionesAsociadas := ["enRegimenPreferencialTerritorialArt17"] }
  , { unidadId := "art-18"
    , categoria := .no_operativa
    , resumen := "Objetivos de la formación teórica y práctica para el emprendimiento."
    , funcionesAsociadas := [] }
  , { unidadId := "art-19"
    , categoria := .estandar_abierto { unidadId := "art-19", conceptoIndeterminado := fronteraArt19MallasCurriculares.conceptoIndeterminado, motivoAbstencion := fronteraArt19MallasCurriculares.motivoAbstencion, autoridadInterprete := fronteraArt19MallasCurriculares.autoridadInterprete }
    , resumen := "Estándar abierto sobre mallas curriculares y capacitación técnica emprendedora."
    , funcionesAsociadas := [] }
  , { unidadId := "art-20"
    , categoria := .no_operativa
    , resumen := "Mandato promocional a los Gobiernos Autónomos Descentralizados para programas de competencias emprendedoras."
    , funcionesAsociadas := [] }
  , { unidadId := "art-21"
    , categoria := .regla_mixta
    , resumen := "Proyectos de emprendimiento como alternativa de titulación sujetos a aprobación institucional y estándares SENESCYT."
    , funcionesAsociadas := ["esAlternativaTitulacionValidaArt21", "fronteraArt21EstandaresTitulacion"] }
  , { unidadId := "art-22"
    , categoria := .no_operativa
    , resumen := "Mandato a establecimientos educativos para promover espacios de difusión de proyectos emprendedores."
    , funcionesAsociadas := [] }
  , { unidadId := "art-23"
    , categoria := .estandar_abierto { unidadId := "art-23", conceptoIndeterminado := fronteraArt23EvaluacionCACES.conceptoIndeterminado, motivoAbstencion := fronteraArt23EvaluacionCACES.motivoAbstencion, autoridadInterprete := fronteraArt23EvaluacionCACES.autoridadInterprete }
    , resumen := "Estándar abierto de evaluación y acreditación del componente emprendimiento por el CACES."
    , funcionesAsociadas := [] }
  , { unidadId := "art-23-1"
    , categoria := .regla_derrotable
    , resumen := "Centros de emprendimiento en IES y priorización de apoyo para beneficiarios del Bono de Desarrollo Humano."
    , funcionesAsociadas := ["prioridadCentroEmprendimientoArt23_1"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Acceso inmediato a servicios financieros y fondos públicos de inversión para inscritos en el RNE."
    , funcionesAsociadas := ["tieneAccesoInmediatoServiciosArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Capital semilla público (Art. 620 COESC) y privado para proyectos con hasta 24 meses de vida."
    , funcionesAsociadas := ["elegibleCapitalSemillaPrivadoArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Capital de riesgo público (Art. 621 COESC) y privado; no constituye endeudamiento bancario tradicional."
    , funcionesAsociadas := ["constituyeDeudaBancariaTradicionalArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_mixta
    , resumen := "Inversión ángel en 4 etapas con tope del 49 % del capital societario y conservación del control por el fundador."
    , funcionesAsociadas := ["EtapaInversionAngelArt27", "inversionAngelValidaArt27"] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Fondos de inversión de capital (riesgo, ángel o semilla) regulados por la JPRF e invertidos en activos elegibles."
    , funcionesAsociadas := ["fondoCapitalInversionValidaArt28"] }
  , { unidadId := "art-29"
    , categoria := .estandar_abierto { unidadId := "art-29", conceptoIndeterminado := fronteraArt29CondicionesFavorablesBanca.conceptoIndeterminado, motivoAbstencion := fronteraArt29CondicionesFavorablesBanca.motivoAbstencion, autoridadInterprete := fronteraArt29CondicionesFavorablesBanca.autoridadInterprete }
    , resumen := "Estándar abierto sobre programas anuales de crédito público y condiciones favorables en tasa, plazo y gracia."
    , funcionesAsociadas := [] }
  , { unidadId := "art-30"
    , categoria := .regla_mixta
    , resumen := "Activos intangibles protegidos nacionalmente como garantía crediticia bajo parámetros de la JPRF."
    , funcionesAsociadas := ["garantiaIntangiblePropuestaValidaArt30", "fronteraArt30ParametrosGarantiaIntangible"] }
  , { unidadId := "art-31"
    , categoria := .regla_determinista
    , resumen := "Valoración de garantías intangibles por compañías constituidas ante SCVS y registradas en SB/SCVS/SEPS."
    , funcionesAsociadas := ["companiaValoradoraHabilitadaArt31"] }
  , { unidadId := "art-32"
    , categoria := .definicion
    , resumen := "Definición operativa de plataformas de crowdfunding conectando promotores e inversores por internet."
    , funcionesAsociadas := ["esOperacionCrowdfundingArt32"] }
  , { unidadId := "art-33"
    , categoria := .regla_determinista
    , resumen := "Control societario SCVS y registro público obligatorio para categorías inversión en acciones o préstamo."
    , funcionesAsociadas := ["requiereRegistroPublicoSCVSArt33"] }
  , { unidadId := "art-34"
    , categoria := .definicion
    , resumen := "Cinco categorías de crowdfunding; inversión en acciones restringida a compañía anónima constituida con acciones transferibles."
    , funcionesAsociadas := ["CategoriaCrowdfundingArt34", "promotorValidoParaCategoriaArt34"] }
  , { unidadId := "art-35"
    , categoria := .regla_determinista
    , resumen := "Cuatro requisitos acumulativos para operar plataformas de fondos colaborativos bajo vigilancia SCVS."
    , funcionesAsociadas := ["cumpleRequisitosPlataformaArt35"] }
  , { unidadId := "art-36"
    , categoria := .regla_determinista
    , resumen := "Servicios autorizados de recepción, clasificación, publicación y búsqueda por criterios objetivos."
    , funcionesAsociadas := ["servicioPermitidoPlataformaArt36"] }
  , { unidadId := "art-37"
    , categoria := .regla_determinista
    , resumen := "Comisiones públicas y prohibición de usar fondos recaudados de terceros para gastos o inversiones propias."
    , funcionesAsociadas := ["usoFondosTercerosPermitidoArt37"] }
  , { unidadId := "art-38"
    , categoria := .regla_determinista
    , resumen := "Obligaciones de las plataformas: cuenta exclusiva, mandato, cumplimiento LAFT y reporte trimestral (3 meses) al RNE."
    , funcionesAsociadas := ["reporteRNEPlataformaEnPlazoArt38"] }
  , { unidadId := "art-39"
    , categoria := .regla_derrotable
    , resumen := "Siete prohibiciones de operación (derrotado el destaque por parámetros objetivos) y prohibición absoluta a personas naturales."
    , funcionesAsociadas := ["conductaPlataformaProhibidaArt39", "personaNaturalPuedeOperarPlataformaArt39"] }
  , { unidadId := "art-40"
    , categoria := .regla_mixta
    , resumen := "Clasificación objetiva no discriminatoria que en ningún caso implica calificación de riesgo ni rentabilidad asegurada."
    , funcionesAsociadas := ["clasificacionImplicaGarantiaORiesgoArt40", "fronteraArt40CriteriosObjetivosCrowdfunding"] }
  , { unidadId := "art-41"
    , categoria := .regla_determinista
    , resumen := "Recaudación vía sistema financiero con tope de 1.000 SBU por proyecto y prohibición de financiamiento simultáneo en más de una plataforma."
    , funcionesAsociadas := ["recaudacionProyectoValidaArt41"] }
  , { unidadId := "art-42"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de publicación y consecución de recursos de 6 meses por proyecto productivo."
    , funcionesAsociadas := ["proyectoDentroPlazoRecaudacionArt42"] }
  , { unidadId := "art-43"
    , categoria := .regla_derrotable
    , resumen := "Orden de liberación al promotor o reversión al inversor en máximo 5 días hábiles, salvo estipulación contractual contraria."
    , funcionesAsociadas := ["ordenCrowdfundingEnPlazoArt43"] }
  , { unidadId := "art-44"
    , categoria := .regla_mixta
    , resumen := "Trabajo emprendedor: prohibición absoluta de trabajo infantil/explotación y delegación reglamentaria de modalidades contractuales."
    , funcionesAsociadas := ["actividadEmprendimientoPermitidaArt44", "fronteraArt44ModalidadesLaborales"] }
  , { unidadId := "art-45"
    , categoria := .regla_determinista
    , resumen := "Afiliación al IESS con beneficios desde el día 1 y liquidación proporcional si termina antes de 1 año."
    , funcionesAsociadas := ["tieneDerechoBeneficiosIESSArt45", "liquidaProporcionalCodigoTrabajoArt45"] }
  , { unidadId := "art-46"
    , categoria := .regla_determinista
    , resumen := "Elegibilidad y tres fases del procedimiento de reestructuración de emprendimientos no disueltos."
    , funcionesAsociadas := ["FaseReestructuracionArt46", "elegibleReestructuracionArt46"] }
  , { unidadId := "art-47"
    , categoria := .regla_determinista
    , resumen := "Competencia de SCVS o SEPS y designación de entidades colaboradoras a costa del emprendimiento."
    , funcionesAsociadas := ["superintendenciaCompetenteArt47", "costoEntidadColaboradoraPagaEmprendimientoArt47"] }
  , { unidadId := "art-48"
    , categoria := .regla_derrotable
    , resumen := "Acreedores participantes, exención de garantías públicas (salvo tributario), exclusión de vinculados (>50%, 1 año, 4º consang/2º afin) y bloqueo de 5 años."
    , funcionesAsociadas := ["acreedorPermitidoArt48", "exentoGarantiaFacilidadesPublicasArt48", "puedeResolicitarTrasTerminacionArt48"] }
  , { unidadId := "art-49"
    , categoria := .regla_determinista
    , resumen := "Admisión a fase inicial y adición automática de la frase 'en reestructuración' a la razón social."
    , funcionesAsociadas := ["razonSocialEnReestructuracionArt49"] }
  , { unidadId := "art-50"
    , categoria := .regla_derrotable
    , resumen := "Protección financiera concursal ipso iure; acreedor que demande pasa a última prelación de pago."
    , funcionesAsociadas := ["acreedorPasaUltimaPrelacionArt50"] }
  , { unidadId := "art-51"
    , categoria := .regla_derrotable
    , resumen := "Restricciones patrimoniales y societarias durante protección concursal, derrotables por autorización de la Superintendencia."
    , funcionesAsociadas := ["actoRestringidoPermitidoArt51"] }
  , { unidadId := "art-52"
    , categoria := .regla_determinista
    , resumen := "Fase de negociación hasta 120 días, ampliación con >=2 acreedores y >=50% del pasivo, y certificados de extinción (>50% si hay pago)."
    , funcionesAsociadas := ["negociacionEnPlazoBaseArt52", "ampliacionNegociacionValidaArt52", "certificadoExtincionConPagoValidoArt52"] }
  , { unidadId := "art-53"
    , categoria := .regla_determinista
    , resumen := "Proveedores de suministro asegurado: su falta impide suscribir el acuerdo y fuerza declarar imposibilidad."
    , funcionesAsociadas := ["imposibilidadPorFaltaProveedorArt53"] }
  , { unidadId := "art-54"
    , categoria := .regla_derrotable
    , resumen := "Confidencialidad de documentación financiera salvo información pública, aceptación de participar o acuerdo de confidencialidad previo."
    , funcionesAsociadas := ["puedeAccederDocumentacionArt54"] }
  , { unidadId := "art-55"
    , categoria := .regla_determinista
    , resumen := "Suscripción del acuerdo por emprendedor y >=2 acreedores (>50% pasivo), mayoría de presentes y quórum de reforma."
    , funcionesAsociadas := ["acuerdoReestructuracionValidoArt55", "aprobadoPorMayoriaPresentesArt55", "puedeReformarAcuerdoArt55"] }
  , { unidadId := "art-56"
    , categoria := .regla_derrotable
    , resumen := "Tratamiento equitativo dentro de la misma clase de acreencias, salvo consentimiento expreso del acreedor."
    , funcionesAsociadas := ["tratoAcreedorValidoArt56"] }
  , { unidadId := "art-57"
    , categoria := .regla_determinista
    , resumen := "Terminación normal (oposición >=50% pasivo) y terminación anticipada (>50% pasivo, emprendedor o entidad colaboradora)."
    , funcionesAsociadas := ["procedeTerminacionNormalArt57", "procedeSolicitudTerminacionAnticipadaArt57"] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .definicion
    , resumen := "Reforma Art. 1 Ley de Compañías: contrato de compañía desde 1 persona con fines lucrativos y sociales/ambientales."
    , funcionesAsociadas := ["contratoCompaniaValidoDR1"] }
  , { unidadId := "disposicion-reformatoria-segunda"
    , categoria := .definicion
    , resumen := "Reforma Art. 2 Ley de Compañías: incorpora a la sociedad por acciones simplificada entre las 6 especies de compañías."
    , funcionesAsociadas := ["EspecieCompaniaDR2", "especieCompaniaReconocidaDR2"] }
  , { unidadId := "disposicion-reformatoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Reforma Art. 19 Ley de Compañías: suprime matrícula de comercio; habilita a las S.A.S. mediante inscripción y publicación web SCVS."
    , funcionesAsociadas := ["habilitadaParaComercioDR3"] }
  , { unidadId := "disposicion-reformatoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Reforma Art. 92 Ley de Compañías: Cía. Ltda. desde 2 personas, denominación no confundible y sigla B.I.C. opcional."
    , funcionesAsociadas := ["constitucionCiaLtdaValidaDR4"] }
  , { unidadId := "disposicion-reformatoria-quinta"
    , categoria := .no_operativa
    , resumen := "Mandato de sustitución del Art. 144 de la Ley de Compañías cuyo texto sustitutivo fue omitido/truncado en el corpus."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Reforma Art. 303 Ley de Compañías: habilita uso de denominación o siglas B.I.C. en comandita por acciones."
    , funcionesAsociadas := ["puedeUsarSiglasBICComanditaDR6"] }
  , { unidadId := "disposicion-reformatoria-septima"
    , categoria := .regla_determinista
    , resumen := "Reforma Art. 431 Ley de Compañías: somete expresamente a las S.A.S. a la vigilancia y control de la SCVS."
    , funcionesAsociadas := ["bajoVigilanciaSCVS_DR7"] }
  , { unidadId := "disposicion-reformatoria-octava"
    , categoria := .no_operativa
    , resumen := "Mandato de inserción de sección innumerada S.A.S. tras Sección VIII Ley de Compañías (cuerpo omitido/truncado en el corpus)."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-novena"
    , categoria := .no_operativa
    , resumen := "Mandato de inserción de sección innumerada B.I.C. tras Sección IX Ley de Compañías (cuerpo omitido/truncado en el corpus)."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-decima"
    , categoria := .regla_determinista
    , resumen := "Reforma COMF Art. 14 num. 55: normas de diferimiento/reestructuración Banca Pública en zonas de emergencia."
    , funcionesAsociadas := ["aplicaNormativaEmergenciaBancaPublicaDR10"] }
  , { unidadId := "disposicion-reformatoria-decimo-primera"
    , categoria := .regla_determinista
    , resumen := "Reforma COMF Art. 62 num. 29: autorización de fondos de garantías crediticias previa evaluación."
    , funcionesAsociadas := ["puedeConformarFondoGarantiasDR11"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Sujeción de trámites a LOETA y sanción a servidores por incumplimiento conforme Art. 35 LOETA y LOSEP."
    , funcionesAsociadas := ["regimenSancionServidorDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Garantía de beneficios legales para emprendimientos promovidos en plataformas digitales."
    , funcionesAsociadas := ["garantizaBeneficiosPlataformaDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .no_operativa
    , resumen := "Cláusula general de reconocimiento de incentivos y beneficios de la legislación ecuatoriana."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para que el Ejecutivo expida el Reglamento General."
    , funcionesAsociadas := ["cumplePlazoTransitorio90Dias"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para crear e implementar el Registro Nacional de Emprendedores (RNE)."
    , funcionesAsociadas := ["cumplePlazoTransitorio90Dias"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para difundir procedimientos y tasas de propiedad intelectual (CAN)."
    , funcionesAsociadas := ["cumplePlazoTransitorio90Dias"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para emitir proceso simplificado de notificación sanitaria para emprendedores."
    , funcionesAsociadas := ["cumplePlazoTransitorio90Dias"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para parámetros de participación de emprendedores en contratación pública."
    , funcionesAsociadas := ["cumplePlazoTransitorio90Dias"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para establecer segmento de crédito y tasa máxima para emprendimientos."
    , funcionesAsociadas := ["cumplePlazoTransitorio90Dias"] }
  , { unidadId := "disposicion-transitoria-septima"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para establecer modalidad de afiliación a la seguridad social de personal emprendedor."
    , funcionesAsociadas := ["cumplePlazoTransitorio90Dias"] }
  , { unidadId := "disposicion-transitoria-octava"
    , categoria := .regla_determinista
    , resumen := "Exoneración de score del buró de crédito en Manabí y Esmeraldas (reestructura en 365 días, vigencia 2 años)."
    , funcionesAsociadas := ["exoneradoBuroCreditoManabiEsmeraldasDT8"] }
  , { unidadId := "disposicion-transitoria-novena"
    , categoria := .no_operativa
    , resumen := "Mandato programático de fomento a emprendimientos culturales entre ente rector de cultura y GADs."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 90 días para que la Superintendencia de Bancos presente normativa de Banca Pública."
    , funcionesAsociadas := ["cumplePlazoTransitorio90Dias"] }
  , { unidadId := "disposicion-transitoria-decimo-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 90 días para mecanismos de garantía crediticia de fondos semilla, riesgo y ángel."
    , funcionesAsociadas := ["cumplePlazoTransitorio90Dias"] }
  , { unidadId := "disposicion-transitoria-decimo-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 180 días para que el CONEIN verifique la Ventanilla Única Empresarial."
    , funcionesAsociadas := ["verificacionVentanillaUnicaEnPlazoDT12"] }
  , { unidadId := "disposicion-transitoria-decimo-tercera"
    , categoria := .regla_determinista
    , resumen := "Informes semestrales (6 meses) por 3 años del Ministerio de Producción a la Asamblea Nacional."
    , funcionesAsociadas := ["seguimientoAsambleaEnReglaDT13"] }
  , { unidadId := "disposicion-transitoria-decimo-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para adaptación de plataformas de fondos colaborativos existentes."
    , funcionesAsociadas := ["cumplePlazoTransitorio90Dias"] }
  , { unidadId := "disposicion-transitoria-decimo-sexta"
    , categoria := .no_operativa
    , resumen := "Mandato programático de fomento a emprendimientos turísticos entre ente rector de turismo y GADs."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia de la Ley a partir de su publicación en el Registro Oficial (28-02-2020)."
    , funcionesAsociadas := ["leyVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_cobertura_exacta_verificada :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_rne_excluye_umbral_trabajadores_o_ventas :
    ∀ (ant : Anios) (trab : Nat) (ventas : DolaresUSD),
      (ant.valor ≥ 5 ∨ trab ≥ 49 ∨ ventas.valor ≥ 1000000) →
      cumpleRequisitosRNEArt12 ant trab ventas = false := by
  intro ant trab ventas h
  unfold cumpleRequisitosRNEArt12 cumpleAntiguedadEmprendimientoArt3
    antiguedadMaxEmprendimientoAniosArt3 topeTrabajadoresExclusivoArt12 topeVentasExclusivoArt12
  rcases h with hAnt | hTrab | hVent
  · have h1 : decide (ant.valor < 5) = false := by
      simp [decide_eq_false_iff_not]; omega
    simp [h1]
  · have h2 : decide (trab < 49) = false := by
      simp [decide_eq_false_iff_not]; omega
    simp [h2]
  · have h3 : decide (ventas.valor < 1000000) = false := by
      simp [decide_eq_false_iff_not]; omega
    simp [h3]

theorem thm_pago_rne_desde_dia_31_en_mora :
    ∀ (diaPago : Dias),
      31 ≤ diaPago.valor →
      estaEnMoraFacturaRNEArt16 diaPago = true ∧
      dentroPlazoPagoRNEArt16 diaPago = false ∧
      1 ≤ (diasMoraFacturaRNEArt16 diaPago).valor := by
  intro diaPago h
  unfold estaEnMoraFacturaRNEArt16 dentroPlazoPagoRNEArt16 diasMoraFacturaRNEArt16
    diaInicioMoraArt16 plazoMaximoPagoRNEArt16
  refine ⟨?_, ?_, ?_⟩
  · simp [decide_eq_true_eq]; omega
  · simp [decide_eq_false_iff_not]; omega
  · dsimp; omega

theorem thm_interes_mora_rne_monotono_deuda :
    ∀ (s1 s2 : CentavosUSD) (tasa : PuntosBase) (diaPago base : Dias),
      s1.valor ≤ s2.valor →
      (interesMoraRNEArt16 s1 tasa diaPago base).valor ≤
      (interesMoraRNEArt16 s2 tasa diaPago base).valor := by
  intro s1 s2 tasa diaPago base h
  unfold interesMoraRNEArt16
  split
  · unfold aplicarPuntosBaseProrrateo
    split
    · exact Nat.le_refl 0
    · dsimp
      apply Nat.div_le_div_right
      apply Nat.mul_le_mul_right
      exact Nat.mul_le_mul_right tasa.valor h
  · exact Nat.le_refl 0

theorem thm_inversion_angel_supera_49_o_sin_control_invalida :
    ∀ (etapa : EtapaInversionAngelArt27) (part : PuntosBase) (ctrl : Bool),
      (4900 < part.valor ∨ ctrl = false) →
      inversionAngelValidaArt27 etapa part ctrl = false := by
  intro etapa part ctrl h
  unfold inversionAngelValidaArt27 topeParticipacionAngelBpsArt27
  rcases h with hPart | hCtrl
  · have h1 : decide (part.valor ≤ 4900) = false := by
      simp [decide_eq_false_iff_not]; omega
    simp [h1]
  · simp [hCtrl]

theorem thm_persona_natural_nunca_opera_crowdfunding :
    ∀ (habitual : Bool),
      personaNaturalPuedeOperarPlataformaArt39 habitual = false := by
  intro habitual
  rfl

theorem thm_crowdfunding_tope_1000_sbu_y_exclusividad :
    ∀ (cat : CategoriaCrowdfundingArt34) (sf : Bool) (monto : SBU) (plats : Nat),
      (1000 < monto.cantidad ∨ plats ≠ 1) →
      recaudacionProyectoValidaArt41 cat sf monto plats = false := by
  intro cat sf monto plats h
  unfold recaudacionProyectoValidaArt41 topeRecaudacionProyectoSBUArt41 maxPlataformasSimultaneasArt41
  rcases h with hM | hP
  · have h1 : decide (monto.cantidad ≤ 1000) = false := by
      simp [decide_eq_false_iff_not]; omega
    simp [h1]
  · simp [hP]

theorem thm_accionista_vinculado_siempre_excluido_art48 :
    ∀ (porc : PuntosBase) (anios : Anios),
      5000 < porc.valor →
      anios.valor ≤ 1 →
      acreedorPermitidoArt48 (.accionistaMayor50 porc anios) = false := by
  intro porc anios hP hA
  unfold acreedorPermitidoArt48 umbralAccionistaVinculadoBpsArt48 ventanaInhabilidadAniosArt48
  simp [decide_eq_true_eq]
  exact ⟨hP, hA⟩

theorem thm_inhabilitacion_5_anios_art48 :
    ∀ (anios : Anios),
      anios.valor < 5 →
      puedeResolicitarTrasTerminacionArt48 true anios = false := by
  intro anios h
  unfold puedeResolicitarTrasTerminacionArt48 sancionInhabilitacionAniosArt48
  simp [decide_eq_false_iff_not]
  omega

theorem thm_ampliacion_art52_requiere_quorum_doble :
    ∀ (ped : Bool) (acr : Nat) (pas : PuntosBase),
      ampliacionNegociacionValidaArt52 ped acr pas = true →
      ped = true ∧ 2 ≤ acr ∧ 5000 ≤ pas.valor := by
  intro ped acr pas h
  unfold ampliacionNegociacionValidaArt52 minAcreedoresAmpliacionArt52 umbralPasivoAmpliacionBpsArt52 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

/-- Anomalía normativa formalizada (Art. 55 inc. 1 vs inc. 3): un acuerdo puede ser aprobado por
    mayoría de acreedores presentes aunque los firmantes representen ≤ 50 % del pasivo total
    negociado (donde el inc. 1 exige > 50 % del pasivo materia de negociación). -/
theorem thm_anomalia_art55_mayoria_presentes_vs_pasivo_total :
    ∀ (votosFavor totalPres : Nat) (pasivoTotal : PuntosBase),
      totalPres > 0 →
      totalPres < 2 * votosFavor →
      pasivoTotal.valor ≤ 5000 →
      aprobadoPorMayoriaPresentesArt55 votosFavor totalPres = true ∧
      acuerdoReestructuracionValidoArt55 true votosFavor pasivoTotal = false := by
  intro votosFavor totalPres pasivoTotal hTot hMaj hPas
  unfold aprobadoPorMayoriaPresentesArt55 acuerdoReestructuracionValidoArt55 umbralPasivoAcuerdoBpsArt55
  refine ⟨?_, ?_⟩
  · simp [decide_eq_true_eq]; exact ⟨hTot, hMaj⟩
  · have hNo : decide (5000 < pasivoTotal.valor) = false := by
      simp [decide_eq_false_iff_not]; omega
    simp [hNo]

theorem thm_beneficios_iess_desde_primer_dia_art45 :
    ∀ (d : Dias),
      1 ≤ d.valor →
      tieneDerechoBeneficiosIESSArt45 true true d = true := by
  intro d hd
  unfold tieneDerechoBeneficiosIESSArt45 diaInicioBeneficiosIESSArt45
  simp [decide_eq_true_eq]
  exact hd

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 3 y Art. 12 (antigüedad < 5 años, trabajadores < 49, ventas < 1.000.000 USD)
    esDefinicionLegalArt3 .emprendimiento = true ∧
    cumpleAntiguedadEmprendimientoArt3 ⟨4⟩ = true ∧
    cumpleAntiguedadEmprendimientoArt3 ⟨5⟩ = false ∧
    cumpleRequisitosRNEArt12 ⟨4⟩ 48 ⟨999999⟩ = true ∧
    cumpleRequisitosRNEArt12 ⟨4⟩ 49 ⟨999999⟩ = false ∧
    cumpleRequisitosRNEArt12 ⟨4⟩ 48 ⟨1000000⟩ = false ∧
    aplicaCategoriaMujerMigranteRetornadaArt12 true true true = true ∧
    -- Art. 6, 7, 8 (CONEIN: votación, Secretaría y frecuencia bimestral 1/2/3 meses)
    tieneVotoDirimenteCONEINArt6 .presidenciaRepublica = true ∧
    requiereRangoViceministroDelegadoArt6 .ministerioProduccion = true ∧
    resolucionCONEINVinculanteArt6 true = true ∧
    convocadoExternoTieneVotoArt6 true = false ∧
    designaSecretariaTecnicaArt7 .presidenciaRepublica = true ∧
    esReunionOrdinariaCONEINEnPlazoArt8 ⟨1⟩ = true ∧
    esReunionOrdinariaCONEINEnPlazoArt8 ⟨2⟩ = true ∧
    esReunionOrdinariaCONEINEnPlazoArt8 ⟨3⟩ = false ∧
    puedeConvocarExtraordinariaCONEINArt8 true = true ∧
    -- Art. 9, 10, 11 (jóvenes 17/18/19 y 34/35/36 años; estrategia 0/1..5/6 años)
    esGrupoPrioritarioCreditoArt9 (.jovenes ⟨17⟩) = false ∧
    esGrupoPrioritarioCreditoArt9 (.jovenes ⟨18⟩) = true ∧
    esGrupoPrioritarioCreditoArt9 (.jovenes ⟨35⟩) = true ∧
    esGrupoPrioritarioCreditoArt9 (.jovenes ⟨36⟩) = false ∧
    sectorEnConsejoConsultivoArt10 .artesanal = true ∧
    recomendacionConsultivoEsVinculanteArt10 true = false ∧
    estrategiaDentroHorizonteArt11 ⟨0⟩ = false ∧
    estrategiaDentroHorizonteArt11 ⟨1⟩ = true ∧
    estrategiaDentroHorizonteArt11 ⟨5⟩ = true ∧
    estrategiaDentroHorizonteArt11 ⟨6⟩ = false ∧
    -- Art. 12.1, 13, 14, 15 (Bolsa, inmuebles, guía 5/6/7, exterior 11/12/13 y 5/6/7)
    faseBolsaHabilitaRNEArt12_1 .acompanamientoEInsercionMercado true true = true ∧
    sancionPerjudicaTercerosArt13 true false = false ∧
    modalidadInmueblePermitidaArt13 .convenioIncubacionGratuita true = true ∧
    guiaNacionalActualizadaEnPlazoArt14 ⟨5⟩ = true ∧
    guiaNacionalActualizadaEnPlazoArt14 ⟨6⟩ = true ∧
    guiaNacionalActualizadaEnPlazoArt14 ⟨7⟩ = false ∧
    reportesComercioExteriorAlDiaArt15 true ⟨12⟩ ⟨6⟩ = true ∧
    reportesComercioExteriorAlDiaArt15 true ⟨13⟩ ⟨6⟩ = false ∧
    reportesComercioExteriorAlDiaArt15 true ⟨12⟩ ⟨7⟩ = false ∧
    -- Art. 16 y Art. 17 (facturas 29/30/31 y mora 30/31/32; frontera 39/40/41 km)
    sujetoPlazo30DiasArt16 true .sociedadNoInscritaRNE = true ∧
    dentroPlazoPagoRNEArt16 ⟨29⟩ = true ∧
    dentroPlazoPagoRNEArt16 ⟨30⟩ = true ∧
    dentroPlazoPagoRNEArt16 ⟨31⟩ = false ∧
    estaEnMoraFacturaRNEArt16 ⟨30⟩ = false ∧
    estaEnMoraFacturaRNEArt16 ⟨31⟩ = true ∧
    interesMoraRNEArt16 ⟨100000⟩ ⟨900⟩ ⟨390⟩ ⟨360⟩ = ⟨9000⟩ ∧
    enRegimenPreferencialTerritorialArt17 true 39 false = true ∧
    enRegimenPreferencialTerritorialArt17 true 40 false = true ∧
    enRegimenPreferencialTerritorialArt17 true 41 false = false := by
  decide

example :
    -- Art. 21 - Art. 31 (titulación, BDH, semilla 23/24/25 meses, ángel 4899/4900/4901 bps)
    esAlternativaTitulacionValidaArt21 true true = true ∧
    prioridadCentroEmprendimientoArt23_1 true true = true ∧
    tieneAccesoInmediatoServiciosArt24 true = true ∧
    elegibleCapitalSemillaPrivadoArt25 ⟨23⟩ = true ∧
    elegibleCapitalSemillaPrivadoArt25 ⟨24⟩ = true ∧
    elegibleCapitalSemillaPrivadoArt25 ⟨25⟩ = false ∧
    constituyeDeudaBancariaTradicionalArt26 .capitalRiesgoPrivado = false ∧
    inversionAngelValidaArt27 .capitalInicio ⟨4899⟩ true = true ∧
    inversionAngelValidaArt27 .capitalInicio ⟨4900⟩ true = true ∧
    inversionAngelValidaArt27 .capitalInicio ⟨4901⟩ true = false ∧
    fondoCapitalInversionValidaArt28 true true = true ∧
    garantiaIntangiblePropuestaValidaArt30 true = true ∧
    companiaValoradoraHabilitadaArt31 true .scvs = true ∧
    -- Art. 32 - Art. 45 (crowdfunding: reporte 2/3/4 meses, tope 999/1000/1001 SBU, 1 plataforma, 5/6/7 meses, 4/5/6 días, IESS día 1 y año 1)
    esOperacionCrowdfundingArt32 true true true = true ∧
    requiereRegistroPublicoSCVSArt33 .inversionAcciones = true ∧
    promotorValidoParaCategoriaArt34 .inversionAcciones (.companiaAnonimaConstituida true) = true ∧
    cumpleRequisitosPlataformaArt35 true true true true = true ∧
    servicioPermitidoPlataformaArt36 true = true ∧
    usoFondosTercerosPermitidoArt37 false = true ∧
    reporteRNEPlataformaEnPlazoArt38 ⟨2⟩ true true = true ∧
    reporteRNEPlataformaEnPlazoArt38 ⟨3⟩ true true = true ∧
    reporteRNEPlataformaEnPlazoArt38 ⟨4⟩ true true = false ∧
    conductaPlataformaProhibidaArt39 (.destacarProyectoArbitrariamente true) = false ∧
    clasificacionImplicaGarantiaORiesgoArt40 true = false ∧
    recaudacionProyectoValidaArt41 .donacion true ⟨999⟩ 1 = true ∧
    recaudacionProyectoValidaArt41 .donacion true ⟨1000⟩ 1 = true ∧
    recaudacionProyectoValidaArt41 .donacion true ⟨1001⟩ 1 = false ∧
    recaudacionProyectoValidaArt41 .donacion true ⟨1000⟩ 2 = false ∧
    proyectoDentroPlazoRecaudacionArt42 ⟨5⟩ = true ∧
    proyectoDentroPlazoRecaudacionArt42 ⟨6⟩ = true ∧
    proyectoDentroPlazoRecaudacionArt42 ⟨7⟩ = false ∧
    ordenCrowdfundingEnPlazoArt43 true false false ⟨4⟩ = some .liberarAlPromotor ∧
    ordenCrowdfundingEnPlazoArt43 true false false ⟨5⟩ = some .liberarAlPromotor ∧
    ordenCrowdfundingEnPlazoArt43 true false false ⟨6⟩ = none ∧
    actividadEmprendimientoPermitidaArt44 false = true ∧
    tieneDerechoBeneficiosIESSArt45 true true ⟨0⟩ = false ∧
    tieneDerechoBeneficiosIESSArt45 true true ⟨1⟩ = true ∧
    liquidaProporcionalCodigoTrabajoArt45 ⟨0⟩ = true ∧
    liquidaProporcionalCodigoTrabajoArt45 ⟨1⟩ = false := by
  decide

example :
    -- Art. 46 - Art. 57 (reestructuración: 5000/5001 bps, 1/2 años, 4/5 consang, 2/3 afin, 4/5/6 años sanción, 119/120/121 días, 1/2/3 acreedores)
    elegibleReestructuracionArt46 ⟨3⟩ true true false = true ∧
    superintendenciaCompetenteArt47 true = .seps ∧
    costoEntidadColaboradoraPagaEmprendimientoArt47 true = true ∧
    acreedorPermitidoArt48 (.accionistaMayor50 ⟨5000⟩ ⟨1⟩) = true ∧
    acreedorPermitidoArt48 (.accionistaMayor50 ⟨5001⟩ ⟨1⟩) = false ∧
    acreedorPermitidoArt48 (.accionistaMayor50 ⟨5001⟩ ⟨2⟩) = true ∧
    acreedorPermitidoArt48 (.administradorOControlInterno ⟨1⟩) = false ∧
    acreedorPermitidoArt48 (.administradorOControlInterno ⟨2⟩) = true ∧
    acreedorPermitidoArt48 (.conyugeOFamiliar 4 3) = false ∧
    acreedorPermitidoArt48 (.conyugeOFamiliar 5 2) = false ∧
    acreedorPermitidoArt48 (.conyugeOFamiliar 5 3) = true ∧
    exentoGarantiaFacilidadesPublicasArt48 false = true ∧
    puedeResolicitarTrasTerminacionArt48 true ⟨4⟩ = false ∧
    puedeResolicitarTrasTerminacionArt48 true ⟨5⟩ = true ∧
    razonSocialEnReestructuracionArt49 true "Andes SAS" = "Andes SAS en reestructuración" ∧
    acreedorPasaUltimaPrelacionArt50 true true = true ∧
    actoRestringidoPermitidoArt51 .constituirOParticiparFideicomiso false = false ∧
    negociacionEnPlazoBaseArt52 ⟨119⟩ = true ∧
    negociacionEnPlazoBaseArt52 ⟨120⟩ = true ∧
    negociacionEnPlazoBaseArt52 ⟨121⟩ = false ∧
    ampliacionNegociacionValidaArt52 true 1 ⟨5000⟩ = false ∧
    ampliacionNegociacionValidaArt52 true 2 ⟨4999⟩ = false ∧
    ampliacionNegociacionValidaArt52 true 2 ⟨5000⟩ = true ∧
    certificadoExtincionConPagoValidoArt52 true ⟨5000⟩ = false ∧
    certificadoExtincionConPagoValidoArt52 true ⟨5001⟩ = true ∧
    imposibilidadPorFaltaProveedorArt53 false = true ∧
    puedeAccederDocumentacionArt54 false false true = true ∧
    acuerdoReestructuracionValidoArt55 true 1 ⟨5001⟩ = false ∧
    acuerdoReestructuracionValidoArt55 true 2 ⟨5000⟩ = false ∧
    acuerdoReestructuracionValidoArt55 true 2 ⟨5001⟩ = true ∧
    aprobadoPorMayoriaPresentesArt55 2 3 = true ∧
    puedeReformarAcuerdoArt55 ⟨6000⟩ ⟨6000⟩ = true ∧
    tratoAcreedorValidoArt56 false true = true ∧
    procedeTerminacionNormalArt57 true ⟨4999⟩ = true ∧
    procedeTerminacionNormalArt57 true ⟨5000⟩ = false ∧
    procedeSolicitudTerminacionAnticipadaArt57 false ⟨5000⟩ = false ∧
    procedeSolicitudTerminacionAnticipadaArt57 false ⟨5001⟩ = true ∧
    -- Reformatorias, Generales, Transitorias (89/90/91, 364/365/366, 1/2/3, 179/180/181, 5/6/7, 2/3/4) y Final (2020-02-27/28/29)
    contratoCompaniaValidoDR1 0 = false ∧
    contratoCompaniaValidoDR1 1 = true ∧
    especieCompaniaReconocidaDR2 .sociedadPorAccionesSimplificada = true ∧
    habilitadaParaComercioDR3 .sociedadPorAccionesSimplificada false true true = true ∧
    constitucionCiaLtdaValidaDR4 1 true = false ∧
    constitucionCiaLtdaValidaDR4 2 true = true ∧
    puedeUsarSiglasBICComanditaDR6 true = true ∧
    bajoVigilanciaSCVS_DR7 .sociedadPorAccionesSimplificada = true ∧
    aplicaNormativaEmergenciaBancaPublicaDR10 true true = true ∧
    puedeConformarFondoGarantiasDR11 true true = true ∧
    regimenSancionServidorDG1 true = true ∧
    garantizaBeneficiosPlataformaDG2 true = true ∧
    cumplePlazoTransitorio90Dias ⟨89⟩ = true ∧
    cumplePlazoTransitorio90Dias ⟨90⟩ = true ∧
    cumplePlazoTransitorio90Dias ⟨91⟩ = false ∧
    exoneradoBuroCreditoManabiEsmeraldasDT8 true true ⟨365⟩ ⟨2⟩ = true ∧
    exoneradoBuroCreditoManabiEsmeraldasDT8 true true ⟨366⟩ ⟨2⟩ = false ∧
    exoneradoBuroCreditoManabiEsmeraldasDT8 true true ⟨365⟩ ⟨3⟩ = false ∧
    verificacionVentanillaUnicaEnPlazoDT12 ⟨179⟩ = true ∧
    verificacionVentanillaUnicaEnPlazoDT12 ⟨180⟩ = true ∧
    verificacionVentanillaUnicaEnPlazoDT12 ⟨181⟩ = false ∧
    seguimientoAsambleaEnReglaDT13 ⟨6⟩ ⟨3⟩ = true ∧
    seguimientoAsambleaEnReglaDT13 ⟨7⟩ ⟨3⟩ = false ∧
    seguimientoAsambleaEnReglaDT13 ⟨6⟩ ⟨4⟩ = false ∧
    leyVigenteEnFechaDFU ⟨2020, 2, 27⟩ = false ∧
    leyVigenteEnFechaDFU ⟨2020, 2, 28⟩ = true ∧
    leyVigenteEnFechaDFU ⟨2020, 2, 29⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_EmprendimientoEInnovacion
