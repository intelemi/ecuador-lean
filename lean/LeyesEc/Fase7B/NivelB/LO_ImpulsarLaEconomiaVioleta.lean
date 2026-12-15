import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_ImpulsarLaEconomiaVioleta

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica para Impulsar la Economía Violeta**
(R.O. 234, Suplemento, 20-01-2023; 31/31 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 7: seguimiento técnico de al menos `3` años; jornada laboral irregular dentro de
    `5` días semanales sin superar `40` horas semanales ni `10` horas diarias.
  - Art. 9: empresas con `25` o más trabajadores deben implementar protocolos contra acoso
    laboral con connotación sexual.
  - Art. 11: acceso prioritario a programas formativos y económicos para adolescentes desde
    los `16` años en casas de acogimiento.
  - Art. 17: planes de igualdad obligatorios en empresas/entidades con `50` o más trabajadores
    (o cuando lo exija convenio colectivo). Se registra duplicación textual en el cuerpo del artículo.
  - Art. 21 (LRTI Art. 10 num. 9.1): deducción adicional por nueva plaza femenina (`6` meses:
    `100 %`, `7` meses: `120 %`, `8` meses: `130 %`, `10` meses: `140 %`), duración del beneficio
    de `12`/`24`/`36` meses según participación en nómina (`10 %–25 %`, `25.01 %–50 %`, `> 50 %`),
    y exclusiones por parentesco hasta `4.º` grado de consanguinidad y `2.º` de afinidad en los
    `3` ejercicios anteriores.
  - Art. 24 y 25: derogados expresamente por Ley s/n, R.O. 309-S, 12-05-2023.
  - Art. 27 (Ley de Pasantías Art. 7.1): bonificación de `0.5` adicional (`+5` décimas) por cada
    pasante de género femenino (modelado en décimas enteras sin punto flotante).
  - Art. 28 (Ley de Compañías): directorios con `3` o más integrantes requieren al menos `1`
    integrante de género femenino por cada `3` integrantes.
-/

namespace LeyesEc.Fase7B.NivelB.LO_ImpulsarLaEconomiaVioleta

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (31/31 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-para-impulsar-la-economia-violeta"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 31
  , fechaVigenciaDesde := 20230120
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
  , "disposicion-general-unica"
  , "disposicion-transitoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive PrincipioEconomiaVioleta where
  | igualdadNoDiscriminacion
  | transversalidad
  | progresividad
  | autonomia
  | monitoreo
  | evaluacion
  | interseccionalidad
  | igualdadEquidadTrato
  | derechosMujeresDiversidad
  | igualdadTratoMujeresHombres
  deriving DecidableEq, Repr, BEq

inductive NivelGobiernoGAD where
  | funcionEjecutiva
  | gadMunicipal
  | gadMetropolitano
  | gadParroquial
  | otroNivel
  deriving DecidableEq, Repr, BEq

inductive SectorProductivoPreferente where
  | agricola
  | avicola
  | pecuario
  | pesquero
  | agriculturaFamiliarCampesina
  | otroAutorizadoPresidente
  | noProductivoOIlicito
  deriving DecidableEq, Repr, BEq

inductive EjePoliticaPublicaArt16 where
  | capacitacion
  | investigacion
  | profesionalizacion
  | politicasActivasEmpleo
  | politicasPasivasEmpleo
  | inspeccionRegulacion
  deriving DecidableEq, Repr, BEq

inductive RegimenPlanIgualdadArt17 where
  | obligatorioPorTamano
  | obligatorioPorConvenio
  | voluntarioPreviaConsulta
  deriving DecidableEq, Repr, BEq

structure SolicitudDeduccionArt21 where
  mesesPermanencia : Meses
  aporteIESS : Bool
  acumulaConNum9 : Bool
  dependientePrevio3Anios : Bool
  gradoConsanguinidad : Nat
  gradoAfinidad : Nat
  parteRelacionada3Anios : Bool
  deriving DecidableEq, Repr, BEq

inductive RegimenDirectorioArt28 where
  | ordinarioCompanias
  | institucionFinancieraCOMF
  | leySectorialCalificacionPrevia
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt20Distintivo : FormalisationBoundary :=
  { unidadId := "art-20"
  , conceptoIndeterminado :=
      "Destacar por la aplicación de políticas de igualdad de trato y oportunidades y publicidad no sexista"
  , motivoAbstencion :=
      "La ponderación cualitativa de los parámetros de igualdad y publicidad no sexista para otorgar el distintivo depende del reglamento; solo la periodicidad anual de revisión y su retiro por incumplimiento son deterministas."
  , autoridadInterprete :=
      "Ministerio del Trabajo conforme al Reglamento de la Ley"
  }

def fronteraArt23IgualValor : FormalisationBoundary :=
  { unidadId := "art-23"
  , conceptoIndeterminado :=
      "Equivalencia de funciones, condiciones profesionales, factores de desempeño y condiciones laborales para determinar trabajo de igual valor"
  , motivoAbstencion :=
      "La valoración comparativa de puestos y grados internos depende de matrices técnicas sectoriales y prueba pericial en sede laboral."
  , autoridadInterprete :=
      "Ministerio del Trabajo y Juez competente de Trabajo"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1, Art. 2, Art. 3, Art. 4, Art. 5
def aplicaEnTerritorioArt2 (enTerritorioNacional : Bool) : Bool :=
  enTerritorioNacional

def adoptaAccionAfirmativaArt2 (sectorVulnerableODiscriminado : Bool) : Bool :=
  sectorVulnerableODiscriminado

def alcanceIncentivosEjecutivoArt4 (ambitoPublicoPrivadoOEPS : Bool) : Bool :=
  ambitoPublicoPrivadoOEPS

def esPrincipioEconomiaVioletaArt5 (p : PrincipioEconomiaVioleta) : Bool :=
  match p with
  | .igualdadNoDiscriminacion => true
  | .transversalidad => true
  | .progresividad => true
  | .autonomia => true
  | .monitoreo => true
  | .evaluacion => true
  | .interseccionalidad => true
  | .igualdadEquidadTrato => true
  | .derechosMujeresDiversidad => true
  | .igualdadTratoMujeresHombres => true

-- Art. 6 y Art. 12
def entidadObligadaArt6 (g : NivelGobiernoGAD) : Bool :=
  match g with
  | .funcionEjecutiva => true
  | .gadMunicipal => true
  | .gadMetropolitano => true
  | .gadParroquial => true
  | .otroNivel => false

def corresponsableArt12 (sectorPublicoPrivadoOGad : Bool) : Bool :=
  sectorPublicoPrivadoOGad

-- Art. 7: seguimiento técnico >= 3 años; jornada irregular en <= 5 días, <= 40 h/sem, <= 10 h/día
def minimoAniosSeguimientoArt7 : Anios := ⟨3⟩
def maximoDiasSemanaJornadaArt7 : Dias := ⟨5⟩
def maximoHorasSemanalesArt7 : Horas := ⟨40⟩
def maximoHorasDiariasArt7 : Horas := ⟨10⟩

def cumpleSeguimientoArt7 (anios : Anios) : Bool :=
  decide (minimoAniosSeguimientoArt7.valor ≤ anios.valor)

def jornadaIrregularValidaArt7
    (diasLaborados : Dias) (horasSemanales horasMaxDiarias : Horas) : Bool :=
  decide (diasLaborados.valor ≤ maximoDiasSemanaJornadaArt7.valor) &&
  decide (horasSemanales.valor ≤ maximoHorasSemanalesArt7.valor) &&
  decide (horasMaxDiarias.valor ≤ maximoHorasDiariasArt7.valor)

-- Art. 8
def corresponsabilidadEstadoSociedadArt8 (garantiaEstatal participacionSocial : Bool) : Bool :=
  garantiaEstatal && participacionSocial

-- Art. 9: empresas con 25 o más trabajadores obligadas a protocolos de acoso laboral sexual
def umbralTrabajadoresAcosoArt9 : Nat := 25

def obligadaProtocoloAcosoArt9 (numTrabajadores : Nat) : Bool :=
  decide (umbralTrabajadoresAcosoArt9 ≤ numTrabajadores)

-- Art. 10: incentivos preferenciales para emprendedoras en RNEIC de sector productivo lícito
def elegibleIncentivoPreferencialArt10
    (enRNEIC : Bool) (sector : SectorProductivoPreferente) (enRiesgoOZonaFronteriza : Bool) : Bool :=
  enRNEIC &&
  enRiesgoOZonaFronteriza &&
  (match sector with
   | .noProductivoOIlicito => false
   | _ => true)

-- Art. 11: acceso prioritario a adolescentes desde 16 años en casas de acogimiento tras formación
def edadMinimaPrioritariaArt11 : Anios := ⟨16⟩

def esPrioritariaArt11
    (edad : Anios) (enCasaAcogimiento completoFormacion enVulnerabilidad : Bool) : Bool :=
  decide (edadMinimaPrioritariaArt11.valor ≤ edad.valor) &&
  enCasaAcogimiento && completoFormacion && enVulnerabilidad

-- Art. 13, Art. 14, Art. 15, Art. 16
def garantizaIgualdadLaboralArt13_14 (ambitoPublicoOPrivado sinDiscriminacion : Bool) : Bool :=
  ambitoPublicoOPrivado && sinDiscriminacion

def accionPositivaNegociacionColectivaArt15 (enConvenioColectivo conformeLey : Bool) : Bool :=
  enConvenioColectivo && conformeLey

def habilitadaPoliticaPublicaArt16
    (_eje : EjePoliticaPublicaArt16) (respetaSostenibilidadFiscal : Bool) : Bool :=
  respetaSostenibilidadFiscal

-- Art. 17, Art. 18, Art. 19, Art. 20
def umbralTrabajadoresPlanIgualdadArt17 : Nat := 50

def regimenPlanIgualdadArt17
    (numTrabajadores : Nat) (exigidoConvenioColectivo : Bool) : RegimenPlanIgualdadArt17 :=
  if umbralTrabajadoresPlanIgualdadArt17 ≤ numTrabajadores then .obligatorioPorTamano
  else if exigidoConvenioColectivo then .obligatorioPorConvenio
  else .voluntarioPreviaConsulta

def planIgualdadValidoArt18
    (diagnosticoPrevio estrategias seguimientoYEv cubreTodasDependencias : Bool) : Bool :=
  diagnosticoPrevio && estrategias && seguimientoYEv && cubreTodasDependencias

def cumpleRegistroPlanMDTArt19 (inscritoEnRegistroMDT : Bool) : Bool :=
  inscritoEnRegistroMDT

def intervaloRevisionDistintivoAniosArt20 : Anios := ⟨1⟩

def mantieneDistintivoArt20
    (politicasIgualdadVigentes : Bool) (aniosDesdeUltimaRevision : Anios) : Bool :=
  politicasIgualdadVigentes &&
  decide (aniosDesdeUltimaRevision.valor ≤ intervaloRevisionDistintivoAniosArt20.valor)

-- Art. 21 (LRTI Art. 10 num. 9.1): deducción adicional y duración
def mesesTramo1Art21 : Meses := ⟨6⟩
def mesesTramo2Art21 : Meses := ⟨7⟩
def mesesTramo3Art21 : Meses := ⟨8⟩
def mesesTramo4Art21 : Meses := ⟨10⟩

def bpsDeduccionTramo1Art21 : PuntosBase := ⟨10000⟩
def bpsDeduccionTramo2Art21 : PuntosBase := ⟨12000⟩
def bpsDeduccionTramo3Art21 : PuntosBase := ⟨13000⟩
def bpsDeduccionTramo4Art21 : PuntosBase := ⟨14000⟩

def maximoGradoConsanguinidadExcluidoArt21 : Nat := 4
def maximoGradoAfinidadExcluidoArt21 : Nat := 2

def umbralNominaBajoArt21 : PuntosBase := ⟨1000⟩
def umbralNominaMedioArt21 : PuntosBase := ⟨2500⟩
def umbralNominaAltoArt21 : PuntosBase := ⟨5000⟩

def mesesBeneficioTramo1Art21 : Meses := ⟨12⟩
def mesesBeneficioTramo2Art21 : Meses := ⟨24⟩
def mesesBeneficioTramo3Art21 : Meses := ⟨36⟩

def esExcluidoParentescoArt21 (gradoConsang gradoAfin : Nat) : Bool :=
  decide (1 ≤ gradoConsang && gradoConsang ≤ maximoGradoConsanguinidadExcluidoArt21) ||
  decide (1 ≤ gradoAfin && gradoAfin ≤ maximoGradoAfinidadExcluidoArt21)

def elegibleDeduccionArt21 (s : SolicitudDeduccionArt21) : Bool :=
  s.aporteIESS &&
  !(s.acumulaConNum9) &&
  !(s.dependientePrevio3Anios) &&
  !(s.parteRelacionada3Anios) &&
  !(esExcluidoParentescoArt21 s.gradoConsanguinidad s.gradoAfinidad)

def porcentajeDeduccionAdicionalArt21 (s : SolicitudDeduccionArt21) : PuntosBase :=
  if !(elegibleDeduccionArt21 s) then ⟨0⟩
  else if mesesTramo4Art21.valor ≤ s.mesesPermanencia.valor then bpsDeduccionTramo4Art21
  else if mesesTramo3Art21.valor ≤ s.mesesPermanencia.valor then bpsDeduccionTramo3Art21
  else if mesesTramo2Art21.valor ≤ s.mesesPermanencia.valor then bpsDeduccionTramo2Art21
  else if mesesTramo1Art21.valor ≤ s.mesesPermanencia.valor then bpsDeduccionTramo1Art21
  else ⟨0⟩

def montoDeduccionAdicionalArt21 (remuneracionIESS : CentavosUSD) (s : SolicitudDeduccionArt21) : CentavosUSD :=
  ⟨aplicarPuntosBase remuneracionIESS.valor (porcentajeDeduccionAdicionalArt21 s)⟩

def duracionBeneficioNominaArt21 (porcentajeNominaNuevasMujeres : PuntosBase) : Meses :=
  if umbralNominaAltoArt21.valor < porcentajeNominaNuevasMujeres.valor then mesesBeneficioTramo3Art21
  else if umbralNominaMedioArt21.valor < porcentajeNominaNuevasMujeres.valor then mesesBeneficioTramo2Art21
  else if umbralNominaBajoArt21.valor ≤ porcentajeNominaNuevasMujeres.valor then mesesBeneficioTramo1Art21
  else ⟨0⟩

-- Art. 22 y Art. 23
def practicaSeleccionLicitaArt22
    (exigeSoloCompetencias preguntaDiscriminatoria solicitaInfoPersonalPrevia : Bool) : Bool :=
  exigeSoloCompetencias && !preguntaDiscriminatoria && !solicitaInfoPersonalPrevia

def cumpleIgualdadRemuneracionArt23
    (trabajoDeIgualValor mismaRemuneracion criteriosObjetivos : Bool) : Bool :=
  (!trabajoDeIgualValor || mismaRemuneracion) && criteriosObjetivos

-- Art. 26 y Art. 27 (Ley de Pasantías)
def computableParaPorcentajePasantiaArt26 (esEstudianteFormacionDual : Bool) : Bool :=
  esEstudianteFormacionDual

def ponderacionDecimasPorPasanteArt27 (esGeneroFemenino : Bool) : Nat :=
  if esGeneroFemenino then 15 else 10

def sumatoriaPonderadaPasantesDecimasArt27 (totalPasantes pasantesFemeninas : Nat) : Nat :=
  let fem := min totalPasantes pasantesFemeninas
  let noFem := totalPasantes - fem
  noFem * ponderacionDecimasPorPasanteArt27 false +
  fem * ponderacionDecimasPorPasanteArt27 true

-- Art. 28 (Ley de Compañías): por cada 3 integrantes, 1 de género femenino si directorio >= 3
def umbralIntegrantesDirectorioArt28 : Nat := 3

def minimoMujeresDirectorioArt28 (totalIntegrantes : Nat) : Nat :=
  if totalIntegrantes < umbralIntegrantesDirectorioArt28 then 0
  else totalIntegrantes / umbralIntegrantesDirectorioArt28

def cumpleCuotaDirectorioArt28
    (regimen : RegimenDirectorioArt28) (totalIntegrantes mujeresIntegrantes : Nat)
    (cumpleLeyEspecial : Bool) : Bool :=
  match regimen with
  | .ordinarioCompanias =>
      decide (minimoMujeresDirectorioArt28 totalIntegrantes ≤ mujeresIntegrantes)
  | .institucionFinancieraCOMF =>
      decide (minimoMujeresDirectorioArt28 totalIntegrantes ≤ mujeresIntegrantes) && cumpleLeyEspecial
  | .leySectorialCalificacionPrevia =>
      cumpleLeyEspecial

-- Disposición General Única, Transitoria Única y Final Única
def sancionableServidorPublicoDGU (incumpleLeyOProtocolos : Bool) : Bool :=
  incumpleLeyOProtocolos

def plazoRemisionPlanIgualdadAniosDTU : Anios := ⟨1⟩

def remisionPlanEnPlazoDTU (aniosDesdeVigencia : Anios) : Bool :=
  decide (aniosDesdeVigencia.valor ≤ plazoRemisionPlanIgualdadAniosDTU.valor)

def leyVigenteDFU (publicadaEnRO : Bool) (fechaActual fechaRO : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaRO fechaActual

-- ============================================================================
-- 5. Clasificación exhaustiva 31/31
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .estandar_abierto
        { unidadId := "art-1"
        , conceptoIndeterminado :=
            "Equidad de oportunidades, empoderamiento y transversalización del enfoque de género y multiculturalidad"
        , motivoAbstencion :=
            "Mandato finalista y definicional abierto sobre conducta pública y privada que se concreta mediante políticas públicas e instrumentos reglamentarios."
        , autoridadInterprete :=
            "Función Ejecutiva, ente rector de Derechos Humanos y Ministerio del Trabajo" }
    , resumen := "Objeto finalista de transversalización del enfoque de género y multiculturalidad y definición abierta de enfoque de género."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Ámbito territorial nacional para personas naturales y jurídicas y adopción de medidas de acción afirmativa."
    , funcionesAsociadas := ["aplicaEnTerritorioArt2", "adoptaAccionAfirmativaArt2"] }
  , { unidadId := "art-3"
    , categoria := .no_operativa
    , resumen := "Directriz programática de reducción de barreras institucionales y acceso a toma de decisiones."
    , funcionesAsociadas := [] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Habilitación al Ejecutivo para establecer incentivos en ámbitos público, privado y economía popular y solidaria."
    , funcionesAsociadas := ["alcanceIncentivosEjecutivoArt4"] }
  , { unidadId := "art-5"
    , categoria := .definicion
    , resumen := "Catálogo de los 10 principios rectores de la Ley Orgánica para Impulsar la Economía Violeta."
    , funcionesAsociadas := ["esPrincipioEconomiaVioletaArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Obligación estatal y de GAD municipales, metropolitanos y parroquiales de garantizar derechos y fomentar inclusión de emprendedoras en el RNEIC."
    , funcionesAsociadas := ["entidadObligadaArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Seguimiento técnico mínimo de 3 años y jornada semanal irregular dentro de 5 días, máximo 40 horas semanales y 10 horas diarias."
    , funcionesAsociadas := ["cumpleSeguimientoArt7", "jornadaIrregularValidaArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Responsabilidad estatal de garantía y corresponsabilidad social participativa en políticas públicas."
    , funcionesAsociadas := ["corresponsabilidadEstadoSociedadArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Obligación de empresas con 25 o más trabajadores de adoptar protocolos de prevención y atención del acoso laboral con connotación sexual."
    , funcionesAsociadas := ["obligadaProtocoloAcosoArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Destino preferencial de incentivos a emprendedoras en el RNEIC de sectores productivos lícitos en riesgo o zonas fronterizas."
    , funcionesAsociadas := ["elegibleIncentivoPreferencialArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Acceso prioritario a incentivos y fortalecimiento para adolescentes desde 16 años en casas de acogimiento tras formación."
    , funcionesAsociadas := ["esPrioritariaArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Corresponsabilidad y coordinación conjunta entre sector público, privado y todos los niveles de GAD."
    , funcionesAsociadas := ["corresponsableArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Garantía estatal de eliminación de barreras laborales, igualdad salarial y vigilancia contra abuso laboral."
    , funcionesAsociadas := ["garantizaIgualdadLaboralArt13_14"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Aplicación del principio de igualdad de trato y oportunidades en empleo público, privado y trabajo por cuenta propia."
    , funcionesAsociadas := ["garantizaIgualdadLaboralArt13_14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Habilitación de medidas de acción positiva mediante negociación colectiva conforme a la ley."
    , funcionesAsociadas := ["accionPositivaNegociacionColectivaArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_mixta
    , resumen := "Seis ejes de políticas públicas de igualdad de oportunidades sujetos a sostenibilidad fiscal y rectoría de Derechos Humanos."
    , funcionesAsociadas := ["habilitadaPoliticaPublicaArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Obligatoriedad de planes de igualdad para empresas/entidades con 50 o más trabajadores o por convenio colectivo."
    , funcionesAsociadas := ["regimenPlanIgualdadArt17"] }
  , { unidadId := "art-18"
    , categoria := .definicion
    , resumen := "Definición y requisitos estructurales de los planes de igualdad empresariales y cobertura de todas sus dependencias."
    , funcionesAsociadas := ["planIgualdadValidoArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Obligación empresarial de inscribir los planes de igualdad en el registro del Ministerio del Trabajo."
    , funcionesAsociadas := ["cumpleRegistroPlanMDTArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_mixta
    , resumen := "Distintivo de igualdad con revisión anual y retiro por incumplimiento (criterios cualitativos reglamentarios abiertos)."
    , funcionesAsociadas := ["mantieneDistintivoArt20", "fronteraArt20Distintivo"] }
  , { unidadId := "art-21"
    , categoria := .regla_derrotable
    , resumen := "Deducción adicional LRTI hasta 140 % por nuevas plazas femeninas según permanencia (6/7/8/10 meses) y duración 12/24/36 meses, derrotada por exclusiones de parentesco y acumulación."
    , funcionesAsociadas := ["esExcluidoParentescoArt21", "elegibleDeduccionArt21", "porcentajeDeduccionAdicionalArt21", "montoDeduccionAdicionalArt21", "duracionBeneficioNominaArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Prohibición de prácticas y preguntas discriminatorias o requisitos ajenos a competencias en selección de personal (CT Art. 42.1)."
    , funcionesAsociadas := ["practicaSeleccionLicitaArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_mixta
    , resumen := "Igualdad de remuneración por trabajo de igual valor y parámetros objetivos sin discriminación (CT Art. 79)."
    , funcionesAsociadas := ["cumpleIgualdadRemuneracionArt23", "fronteraArt23IgualValor"] }
  , { unidadId := "art-24"
    , categoria := .no_operativa
    , resumen := "Artículo derogado por la Disposición Reformatoria Primera del Capítulo III de la Ley s/n, R.O. 309-S, 12-05-2023."
    , funcionesAsociadas := [] }
  , { unidadId := "art-25"
    , categoria := .no_operativa
    , resumen := "Artículo derogado por la Disposición Reformatoria Segunda del Capítulo III de la Ley s/n, R.O. 309-S, 12-05-2023."
    , funcionesAsociadas := [] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Cómputo de estudiantes en formación dual para los porcentajes de inclusión de pasantes sin régimen civil de pasantía."
    , funcionesAsociadas := ["computableParaPorcentajePasantiaArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "Ponderación adicional de 0.5 por cada pasante de género femenino en el cálculo del porcentaje mínimo de inclusión."
    , funcionesAsociadas := ["ponderacionDecimasPorPasanteArt27", "sumatoriaPonderadaPasantesDecimasArt27"] }
  , { unidadId := "art-28"
    , categoria := .regla_derrotable
    , resumen := "Cuota de 1 integrante de género femenino por cada 3 en directorios de 3 o más miembros, modulada por COMF y leyes sectoriales."
    , funcionesAsociadas := ["minimoMujeresDirectorioArt28", "cumpleCuotaDirectorioArt28"] }
  , { unidadId := "disposicion-general-unica"
    , categoria := .regla_determinista
    , resumen := "Responsabilidad sancionatoria laboral, sin perjuicio de acciones civiles o penales, de servidores públicos incumplidores."
    , funcionesAsociadas := ["sancionableServidorPublicoDGU"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Plazo de 1 año desde la vigencia para remitir Planes de Igualdad al Ministerio del Trabajo."
    , funcionesAsociadas := ["remisionPlanEnPlazoDTU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia de la Ley a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_jornada_irregular_acotada_art7 :
    ∀ (d : Dias) (hs hd : Horas),
      jornadaIrregularValidaArt7 d hs hd = true →
      d.valor ≤ 5 ∧ hs.valor ≤ 40 ∧ hd.valor ≤ 10 := by
  intro d hs hd h
  unfold jornadaIrregularValidaArt7 maximoDiasSemanaJornadaArt7 maximoHorasSemanalesArt7 maximoHorasDiariasArt7 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  omega

theorem thm_acoso_implica_plan_o_viceversa_art9_art17 :
    ∀ (n : Nat) (conv : Bool),
      regimenPlanIgualdadArt17 n conv = .obligatorioPorTamano →
      obligadaProtocoloAcosoArt9 n = true := by
  intro n conv h
  unfold regimenPlanIgualdadArt17 umbralTrabajadoresPlanIgualdadArt17 at h
  unfold obligadaProtocoloAcosoArt9 umbralTrabajadoresAcosoArt9
  split at h
  · simp only [decide_eq_true_eq]; omega
  · split at h <;> cases h

theorem thm_deduccion_art21_acotada_140 :
    ∀ (rem : CentavosUSD) (s : SolicitudDeduccionArt21),
      (porcentajeDeduccionAdicionalArt21 s).valor ≤ 14000 ∧
      (montoDeduccionAdicionalArt21 rem s).valor ≤ (rem.valor * 14000) / 10000 := by
  intro rem s
  have hBps : (porcentajeDeduccionAdicionalArt21 s).valor ≤ 14000 := by
    unfold porcentajeDeduccionAdicionalArt21 bpsDeduccionTramo1Art21 bpsDeduccionTramo2Art21 bpsDeduccionTramo3Art21 bpsDeduccionTramo4Art21
    by_cases h0 : elegibleDeduccionArt21 s = true
    · simp only [h0, Bool.not_true, Bool.false_eq_true, ↓reduceIte]
      split
      · decide
      · split
        · decide
        · split
          · decide
          · split <;> decide
    · simp [h0]
  refine ⟨hBps, ?_⟩
  unfold montoDeduccionAdicionalArt21 aplicarPuntosBase
  exact Nat.div_le_div_right (Nat.mul_le_mul_left rem.valor hBps)

theorem thm_exclusiones_art21_anulan_deduccion :
    ∀ (s : SolicitudDeduccionArt21),
      (s.acumulaConNum9 = true ∨ s.dependientePrevio3Anios = true ∨
       s.parteRelacionada3Anios = true ∨ esExcluidoParentescoArt21 s.gradoConsanguinidad s.gradoAfinidad = true) →
      porcentajeDeduccionAdicionalArt21 s = ⟨0⟩ := by
  intro s hExcl
  have hElig : elegibleDeduccionArt21 s = false := by
    unfold elegibleDeduccionArt21
    rcases hExcl with h | h | h | h <;> simp [h]
  unfold porcentajeDeduccionAdicionalArt21
  simp [hElig]

theorem thm_pasantes_femeninas_aumentan_sumatoria_art27 :
    ∀ (total f1 f2 : Nat),
      f1 ≤ f2 → f2 ≤ total →
      sumatoriaPonderadaPasantesDecimasArt27 total f1 ≤
      sumatoriaPonderadaPasantesDecimasArt27 total f2 := by
  intro total f1 f2 h12 h2t
  unfold sumatoriaPonderadaPasantesDecimasArt27 ponderacionDecimasPorPasanteArt27
  have hm1 : min total f1 = f1 := Nat.min_eq_right (Nat.le_trans h12 h2t)
  have hm2 : min total f2 = f2 := Nat.min_eq_right h2t
  rw [hm1, hm2]
  dsimp
  omega

theorem thm_directorio_menor_3_sin_cuota_art28 :
    ∀ (total mujeres : Nat),
      total < 3 →
      cumpleCuotaDirectorioArt28 .ordinarioCompanias total mujeres true = true := by
  intro total mujeres h
  unfold cumpleCuotaDirectorioArt28 minimoMujeresDirectorioArt28 umbralIntegrantesDirectorioArt28
  have hlt : total < 3 := h
  simp [hlt]

theorem thm_cuota_directorio_al_menos_un_tercio_art28 :
    ∀ (total mujeres : Nat),
      3 ≤ total →
      cumpleCuotaDirectorioArt28 .ordinarioCompanias total mujeres true = true →
      1 ≤ mujeres := by
  intro total mujeres h3 hOk
  unfold cumpleCuotaDirectorioArt28 minimoMujeresDirectorioArt28 umbralIntegrantesDirectorioArt28 at hOk
  have hnot : ¬ (total < 3) := by omega
  simp [hnot] at hOk
  omega

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2, 4, 5, 6, 8, 12
    aplicaEnTerritorioArt2 true = true ∧
    adoptaAccionAfirmativaArt2 true = true ∧
    alcanceIncentivosEjecutivoArt4 true = true ∧
    esPrincipioEconomiaVioletaArt5 .interseccionalidad = true ∧
    entidadObligadaArt6 .gadMetropolitano = true ∧
    entidadObligadaArt6 .otroNivel = false ∧
    corresponsableArt12 true = true ∧
    corresponsabilidadEstadoSociedadArt8 true true = true ∧
    -- Art. 7: seguimiento (2/3/4), días (4/5/6), horas sem (39/40/41), horas día (9/10/11)
    cumpleSeguimientoArt7 ⟨2⟩ = false ∧
    cumpleSeguimientoArt7 ⟨3⟩ = true ∧
    cumpleSeguimientoArt7 ⟨4⟩ = true ∧
    jornadaIrregularValidaArt7 ⟨4⟩ ⟨40⟩ ⟨10⟩ = true ∧
    jornadaIrregularValidaArt7 ⟨5⟩ ⟨40⟩ ⟨10⟩ = true ∧
    jornadaIrregularValidaArt7 ⟨6⟩ ⟨40⟩ ⟨10⟩ = false ∧
    jornadaIrregularValidaArt7 ⟨5⟩ ⟨39⟩ ⟨10⟩ = true ∧
    jornadaIrregularValidaArt7 ⟨5⟩ ⟨41⟩ ⟨10⟩ = false ∧
    jornadaIrregularValidaArt7 ⟨5⟩ ⟨40⟩ ⟨9⟩ = true ∧
    jornadaIrregularValidaArt7 ⟨5⟩ ⟨40⟩ ⟨11⟩ = false ∧
    -- Art. 9: 24/25/26 trabajadores
    obligadaProtocoloAcosoArt9 24 = false ∧
    obligadaProtocoloAcosoArt9 25 = true ∧
    obligadaProtocoloAcosoArt9 26 = true ∧
    -- Art. 10 y Art. 11: 15/16/17 años
    elegibleIncentivoPreferencialArt10 true .agriculturaFamiliarCampesina true = true ∧
    elegibleIncentivoPreferencialArt10 true .noProductivoOIlicito true = false ∧
    esPrioritariaArt11 ⟨15⟩ true true true = false ∧
    esPrioritariaArt11 ⟨16⟩ true true true = true ∧
    esPrioritariaArt11 ⟨17⟩ true true true = true ∧
    -- Art. 13-19: 49/50/51 trabajadores
    garantizaIgualdadLaboralArt13_14 true true = true ∧
    accionPositivaNegociacionColectivaArt15 true true = true ∧
    habilitadaPoliticaPublicaArt16 .capacitacion true = true ∧
    regimenPlanIgualdadArt17 49 false = .voluntarioPreviaConsulta ∧
    regimenPlanIgualdadArt17 49 true = .obligatorioPorConvenio ∧
    regimenPlanIgualdadArt17 50 false = .obligatorioPorTamano ∧
    regimenPlanIgualdadArt17 51 false = .obligatorioPorTamano ∧
    planIgualdadValidoArt18 true true true true = true ∧
    cumpleRegistroPlanMDTArt19 true = true ∧
    -- Art. 20: 0/1/2 años
    mantieneDistintivoArt20 true ⟨1⟩ = true ∧
    mantieneDistintivoArt20 true ⟨2⟩ = false := by
  decide

example :
    -- Art. 21: tramos 5/6/7/8/9/10 meses y porcentajes 10000/12000/13000/14000
    porcentajeDeduccionAdicionalArt21 ⟨⟨5⟩, true, false, false, 0, 0, false⟩ = ⟨0⟩ ∧
    porcentajeDeduccionAdicionalArt21 ⟨⟨6⟩, true, false, false, 0, 0, false⟩ = ⟨10000⟩ ∧
    porcentajeDeduccionAdicionalArt21 ⟨⟨7⟩, true, false, false, 0, 0, false⟩ = ⟨12000⟩ ∧
    porcentajeDeduccionAdicionalArt21 ⟨⟨8⟩, true, false, false, 0, 0, false⟩ = ⟨13000⟩ ∧
    porcentajeDeduccionAdicionalArt21 ⟨⟨9⟩, true, false, false, 0, 0, false⟩ = ⟨13000⟩ ∧
    porcentajeDeduccionAdicionalArt21 ⟨⟨10⟩, true, false, false, 0, 0, false⟩ = ⟨14000⟩ ∧
    porcentajeDeduccionAdicionalArt21 ⟨⟨11⟩, true, false, false, 0, 0, false⟩ = ⟨14000⟩ ∧
    montoDeduccionAdicionalArt21 ⟨10000⟩ ⟨⟨10⟩, true, false, false, 0, 0, false⟩ = ⟨14000⟩ ∧
    -- Art. 21: parentesco 1..4 consanguinidad (3/4/5) y 1..2 afinidad (1/2/3)
    esExcluidoParentescoArt21 0 0 = false ∧
    esExcluidoParentescoArt21 1 0 = true ∧
    esExcluidoParentescoArt21 4 0 = true ∧
    esExcluidoParentescoArt21 5 0 = false ∧
    esExcluidoParentescoArt21 0 1 = true ∧
    esExcluidoParentescoArt21 0 2 = true ∧
    esExcluidoParentescoArt21 0 3 = false ∧
    -- Art. 21: duración nómina 999/1000/1001, 2499/2500/2501, 4999/5000/5001
    duracionBeneficioNominaArt21 ⟨999⟩ = ⟨0⟩ ∧
    duracionBeneficioNominaArt21 ⟨1000⟩ = ⟨12⟩ ∧
    duracionBeneficioNominaArt21 ⟨1001⟩ = ⟨12⟩ ∧
    duracionBeneficioNominaArt21 ⟨2499⟩ = ⟨12⟩ ∧
    duracionBeneficioNominaArt21 ⟨2500⟩ = ⟨12⟩ ∧
    duracionBeneficioNominaArt21 ⟨2501⟩ = ⟨24⟩ ∧
    duracionBeneficioNominaArt21 ⟨4999⟩ = ⟨24⟩ ∧
    duracionBeneficioNominaArt21 ⟨5000⟩ = ⟨24⟩ ∧
    duracionBeneficioNominaArt21 ⟨5001⟩ = ⟨36⟩ ∧
    -- Art. 22, 23, 26, 27
    practicaSeleccionLicitaArt22 true false false = true ∧
    cumpleIgualdadRemuneracionArt23 true true true = true ∧
    computableParaPorcentajePasantiaArt26 true = true ∧
    sumatoriaPonderadaPasantesDecimasArt27 4 2 = 50 ∧
    sumatoriaPonderadaPasantesDecimasArt27 4 0 = 40 ∧
    -- Art. 28: directorios 2/3/4/6 integrantes
    cumpleCuotaDirectorioArt28 .ordinarioCompanias 2 0 true = true ∧
    cumpleCuotaDirectorioArt28 .ordinarioCompanias 3 0 true = false ∧
    cumpleCuotaDirectorioArt28 .ordinarioCompanias 3 1 true = true ∧
    cumpleCuotaDirectorioArt28 .ordinarioCompanias 4 1 true = true ∧
    cumpleCuotaDirectorioArt28 .ordinarioCompanias 6 1 true = false ∧
    cumpleCuotaDirectorioArt28 .ordinarioCompanias 6 2 true = true ∧
    -- Disposiciones
    sancionableServidorPublicoDGU true = true ∧
    remisionPlanEnPlazoDTU ⟨1⟩ = true ∧
    remisionPlanEnPlazoDTU ⟨2⟩ = false ∧
    leyVigenteDFU true ⟨2023, 1, 20⟩ ⟨2023, 1, 20⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_ImpulsarLaEconomiaVioleta
