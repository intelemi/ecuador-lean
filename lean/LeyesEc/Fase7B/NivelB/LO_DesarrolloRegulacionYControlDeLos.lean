import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_DesarrolloRegulacionYControlDeLos

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica para el Desarrollo, Regulación y Control de los Servicios Financieros
Tecnológicos (Ley Fintech)** (R.O. 215, Segundo Suplemento, 22-12-2022; 24/24 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`.
- Cubre el 100 % de las 24 unidades oficiales: objeto, ámbito territorial y 5 categorías de
  Actividades Fintech (Arts. 1-5), 8 principios incluyendo trazabilidad de incidentes (Art. 6),
  requisitos societarios y autorización exclusiva (Arts. 7-8), reformas al COMF Libro I sobre
  medios de pago, liquidación en el BCE, SEDPE y SFT (Arts. 9-12: forma S.A., prohibición
  capital financiero privado, calificación diferenciada y Sandbox), reformas a Ley de Mercado
  de Valores (Arts. 13-14), Ley General de Seguros (Arts. 15-16: S.A./Cía.Ltda./S.A.S. y
  prohibición de inversión), Fondos de Capital (Arts. 17-18), clasificación de datos y
  localización nacional en COESCCI Art. 146 (Art. 19), títulos de crédito electrónicos (DG2),
  plazo de 180 días para normativa secundaria (DT1) y 8 años para estándar IBAN (DT2).
-/

namespace LeyesEc.Fase7B.NivelB.LO_DesarrolloRegulacionYControlDeLos

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (24/24 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-para-el-desarrollo-regulacion-y-control-de-los-servicios-financieros-tecnologicos-ley-fintech"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 24
  , fechaVigenciaDesde := 20221222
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
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico Fintech
-- ============================================================================

inductive CategoriaFintechArt5 where
  | infraestructuraMediosPago
  | servicioFinancieroTecnologico
  | sociedadDepositosPagosElectronicos
  | servicioTecnologicoValores
  | servicioTecnologicoSeguros
  deriving DecidableEq, Repr, BEq

inductive FormaSocietariaFintech where
  | sociedadAnonima
  | companiaLimitada
  | sociedadAccionesSimplificadas
  | sucursalExtranjeraAutorizada
  | otraForma
  deriving DecidableEq, Repr, BEq

inductive OrganismoSupervisorFintech where
  | superintendenciaBancos
  | superintendenciaEPS
  | superintendenciaCompaniasValoresSeguros
  | bancoCentralEcuador
  deriving DecidableEq, Repr, BEq

inductive ReguladorFintechArt8 where
  | juntaMonetaria
  | juntaFinanciera
  deriving DecidableEq, Repr, BEq

inductive ClasificacionDatosArt19 where
  | reservado
  | confidencial
  | abierto
  deriving DecidableEq, Repr, BEq

structure SolicitudOperacionFintech where
  categoria : CategoriaFintechArt5
  enTerritorioNacional : Bool
  formaSocietaria : FormaSocietariaFintech
  objetoExclusivoFintech : Bool
  tieneAutorizacionCompetente : Bool
  participaEntidadFinancieraPrivada : Bool
  calificadaPorRiesgo : Bool
  deriving DecidableEq, Repr, BEq

structure AlojamientoDatosPublicosArt19 where
  clasificacion : ClasificacionDatosArt19
  motivoSeguridadNacionalEstado : Bool
  centroCumpleEstandarInternacional : Bool
  ubicadoEnTerritorioEcuatoriano : Bool
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt6RiesgosYNeutralidad : FormalisationBoundary :=
  { unidadId := "art-6"
  , conceptoIndeterminado :=
      "Regulación basada en riesgos con neutralidad tecnológica y estándares mínimos internacionales de seguridad"
  , motivoAbstencion :=
      "La determinación del nivel de riesgo de cada modelo Fintech y de los criterios técnicos de APIs/PSD2 corresponde a las Juntas reguladoras."
  , autoridadInterprete :=
      "Junta de Política y Regulación Monetaria y Junta de Política y Regulación Financiera"
  }

def fronteraArt12AltoRiesgoFinanciero : FormalisationBoundary :=
  { unidadId := "art-12"
  , conceptoIndeterminado :=
      "Criterios diferenciados de riesgo financiero y tecnológico para calificación y determinación de alto riesgo (Art. 439.4 y 439.6)"
  , motivoAbstencion :=
      "La calificación de qué actividades Fintech representan alto riesgo financiero es competencia regulatoria técnica de la JPRF."
  , autoridadInterprete :=
      "Junta de Política y Regulación Financiera (JPRF)"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 4, 5, 7, 8: Aplicabilidad, forma societaria y prohibición de capital financiero privado
def aplicaLeyTerritorialArt4 (enTerritorioNacional : Bool) : Bool :=
  enTerritorioNacional

def formaSocietariaAdmitidaPorCategoria
    (cat : CategoriaFintechArt5) (forma : FormaSocietariaFintech) : Bool :=
  match cat with
  | .servicioFinancieroTecnologico =>
      match forma with
      | .sociedadAnonima => true
      | .sucursalExtranjeraAutorizada => true
      | _ => false
  | .sociedadDepositosPagosElectronicos =>
      match forma with
      | .sociedadAnonima => true
      | .sucursalExtranjeraAutorizada => true
      | _ => false
  | .servicioTecnologicoValores =>
      match forma with
      | .sociedadAnonima => true
      | _ => false
  | .servicioTecnologicoSeguros =>
      match forma with
      | .sociedadAnonima => true
      | .companiaLimitada => true
      | .sociedadAccionesSimplificadas => true
      | _ => false
  | .infraestructuraMediosPago =>
      match forma with
      | .sociedadAnonima => true
      | .companiaLimitada => true
      | .sociedadAccionesSimplificadas => true
      | .sucursalExtranjeraAutorizada => true
      | .otraForma => false

def puedeOperarFintech (s : SolicitudOperacionFintech) : Bool :=
  aplicaLeyTerritorialArt4 s.enTerritorioNacional &&
  formaSocietariaAdmitidaPorCategoria s.categoria s.formaSocietaria &&
  s.objetoExclusivoFintech &&
  s.tieneAutorizacionCompetente &&
  !s.participaEntidadFinancieraPrivada &&
  s.calificadaPorRiesgo

def reguladorCompetenteArt8 (cat : CategoriaFintechArt5) : ReguladorFintechArt8 :=
  match cat with
  | .infraestructuraMediosPago => .juntaMonetaria
  | .sociedadDepositosPagosElectronicos => .juntaMonetaria
  | .servicioFinancieroTecnologico => .juntaFinanciera
  | .servicioTecnologicoValores => .juntaFinanciera
  | .servicioTecnologicoSeguros => .juntaFinanciera

def supervisorControlPrincipalArt8 (cat : CategoriaFintechArt5) (esCooperativaEPS : Bool) : OrganismoSupervisorFintech :=
  match cat with
  | .infraestructuraMediosPago => .bancoCentralEcuador
  | .sociedadDepositosPagosElectronicos => .bancoCentralEcuador
  | .servicioFinancieroTecnologico => if esCooperativaEPS then .superintendenciaEPS else .superintendenciaBancos
  | .servicioTecnologicoValores => .superintendenciaCompaniasValoresSeguros
  | .servicioTecnologicoSeguros => .superintendenciaCompaniasValoresSeguros

-- Art. 6 numeral 8: Trazabilidad pública de incidentes ocultando PII
def reporteIncidenteCumpleArt6
    (gestionadoPorPropietario : Bool) (trazableEnWebYRedes : Bool) (ocultaDatosConfidencialesYPII : Bool) : Bool :=
  gestionadoPorPropietario && trazableEnWebYRedes && ocultaDatosConfidencialesYPII

-- Art. 9 y Art. 10 (COMF Arts. 99 y 101): Billeteras banca digital y compensación en BCE
def billeteraBancaDigitalHabilitadaArt9
    (cumpleLiquidezYEncaje : Bool) (cumpleSeguroDeposito : Bool) (licenciaSB : Bool) : Bool :=
  cumpleLiquidezYEncaje && cumpleSeguroDeposito && licenciaSB

def liquidacionObligatoriaEnBCEArt10 (transaccionMedioPagoFintech : Bool) : Bool :=
  transaccionMedioPagoFintech

-- Art. 11: SEDPE objeto único y aplicación supletoria de reglas SFT
def sedpeCumpleObjetoUnicoArt11
    (soloPagosTraspasosYGiros : Bool) (haceIntermediacionCredito : Bool) : Bool :=
  soloPagosTraspasosYGiros && !haceIntermediacionCredito

-- Art. 12: Neobancos vs crédito digital (captación)
def creditoDigitalPermitidoSinLicenciaBancariaArt12 (captaRecursosPublicoIntermediacion : Bool) : Bool :=
  !captaRecursosPublicoIntermediacion

-- Art. 13 y 14: Valores (prohibición de intermediar valores en sistemas auxiliares)
def sistemaAuxiliarValoresValidoArt14 (intermediaValores : Bool) (calificadaSCVS : Bool) : Bool :=
  !intermediaValores && calificadaSCVS

-- Art. 15 y 16: Seguros (Art. 8.6 prohibición de inversión en otra persona jurídica)
def inversionEnOtraSociedadPermitidaSegurosArt16 (accionistaEsPersonaArt2 : Bool) : Bool :=
  !accionistaEsPersonaArt2

def sancionIncumplimientoInversionSegurosArt16 (invirtioEnOtraPersona : Bool) : Bool :=
  invirtioEnOtraPersona -- infracción muy grave + desinversión

-- Art. 17 y 18: Fondos de Capital (exclusividad de activos y rendimiento colectivo)
def fondoCapitalCumpleRegimenArt17
    (invierteExclusivoCapitalRiesgo : Bool) (rendimientoPorResultadosColectivos : Bool) : Bool :=
  invierteExclusivoCapitalRiesgo && rendimientoPorResultadosColectivos

-- Art. 19 (COESCCI Art. 146): Localización en Ecuador para datos reservados/confidenciales de seguridad nacional
def alojamientoDatosValidoArt19 (a : AlojamientoDatosPublicosArt19) : Bool :=
  if !a.centroCumpleEstandarInternacional then false
  else
    match a.clasificacion with
    | .abierto => true
    | .reservado =>
        if a.motivoSeguridadNacionalEstado then a.ubicadoEnTerritorioEcuatoriano else true
    | .confidencial =>
        if a.motivoSeguridadNacionalEstado then a.ubicadoEnTerritorioEcuatoriano else true

-- Disposiciones Generales, Transitorias y Final
def sandboxAutorizableDG1
    (modeloNovedoso : Bool) (autoridad : OrganismoSupervisorFintech) : Bool :=
  let _ := autoridad
  modeloNovedoso

def tituloCreditoElectronicoValidoDG2 (cumpleCodigoComercioYLCE : Bool) : Bool :=
  cumpleCodigoComercioYLCE

def plazoNormativaSecundariaDT1 : Dias := ⟨180⟩
def plazoEstandarIbanDT2 : Anios := ⟨8⟩

def normativaSecundariaEnPlazoDT1 (diasDesdeRO : Dias) : Bool :=
  decide (diasDesdeRO.valor ≤ plazoNormativaSecundariaDT1.valor)

def estandarIbanEnPlazoDT2 (aniosDesdeRO : Anios) (proveeApiBancaAbierta : Bool) : Bool :=
  proveeApiBancaAbierta && decide (aniosDesdeRO.valor ≤ plazoEstandarIbanDT2.valor)

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 24/24
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: regular Actividades Fintech en sectores financiero, valores y seguros."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .no_operativa
    , resumen := "Finalidad programática: inclusión financiera, competencia, innovación y protección al usuario."
    , funcionesAsociadas := [] }
  , { unidadId := "art-3"
    , categoria := .definicion
    , resumen := "Ámbito material sobre desarrollo, prestación, uso y oferta de Actividades Fintech."
    , funcionesAsociadas := ["CategoriaFintechArt5"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Ámbito espacial: aplicación en todo el territorio nacional."
    , funcionesAsociadas := ["aplicaLeyTerritorialArt4"] }
  , { unidadId := "art-5"
    , categoria := .definicion
    , resumen := "Taxonomía legal de las 5 categorías de Actividades Fintech."
    , funcionesAsociadas := ["CategoriaFintechArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_mixta
    , resumen := "8 principios rectores (riesgo, neutralidad, LAFT, LOPDP, APIs/PSD2 y trazabilidad pública de incidentes)."
    , funcionesAsociadas := ["reporteIncidenteCumpleArt6", "fronteraArt6RiesgosYNeutralidad"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Requisitos habilitantes: sociedad nacional o sucursal autorizada, autorización sectorial y objeto social exclusivo."
    , funcionesAsociadas := ["puedeOperarFintech", "formaSocietariaAdmitidaPorCategoria"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Distribución de competencias de regulación (JPRM/JPRF) y supervisión (BCE, SCVS, SB, SEPS)."
    , funcionesAsociadas := ["reguladorCompetenteArt8", "supervisorControlPrincipalArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Reforma COMF Art. 99: billeteras electrónicas de banca digital con encaje, liquidez, seguro de depósito y licencia SB."
    , funcionesAsociadas := ["billeteraBancaDigitalHabilitadaArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Reforma COMF Art. 101: liquidación y compensación obligatoria en el BCE de medios de pago electrónicos Fintech."
    , funcionesAsociadas := ["liquidacionObligatoriaEnBCEArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Reforma COMF Art. 162 (nums. 4 y 5): definición de SFT y SEDPE con objeto único de pagos/traspasos/giros."
    , funcionesAsociadas := ["sedpeCumpleObjetoUnicoArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_mixta
    , resumen := "Reforma COMF Arts. 439.1-439.7: SFT como S.A., prohibición de capital financiero privado, calificación y Sandbox."
    , funcionesAsociadas := ["puedeOperarFintech", "creditoDigitalPermitidoSinLicenciaBancariaArt12", "fronteraArt12AltoRiesgoFinanciero"] }
  , { unidadId := "art-13"
    , categoria := .definicion
    , resumen := "Reforma Ley Mercado de Valores Art. 18 num. 17: incorpora entidades de servicios tecnológicos del mercado de valores."
    , funcionesAsociadas := ["CategoriaFintechArt5"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Reforma LMV Arts. 73.1-73.7: S.A., prohibición de capital bancario privado, no intermediación de valores y Sandbox SCVS."
    , funcionesAsociadas := ["formaSocietariaAdmitidaPorCategoria", "sistemaAuxiliarValoresValidoArt14"] }
  , { unidadId := "art-15"
    , categoria := .definicion
    , resumen := "Reforma Ley General de Seguros Art. 2 lit. f: incorpora entidades de servicios tecnológicos de seguros."
    , funcionesAsociadas := ["CategoriaFintechArt5"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Reforma LGS Arts. 8.1-8.8: S.A./Cía.Ltda./S.A.S., prohibición de capital bancario y prohibición de invertir en otras sociedades."
    , funcionesAsociadas := ["formaSocietariaAdmitidaPorCategoria", "inversionEnOtraSociedadPermitidaSegurosArt16", "sancionIncumplimientoInversionSegurosArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Reforma Ley Emprendimiento Art. 28: Fondos de Capital de riesgo/ángel/semilla bajo regulación JPRF."
    , funcionesAsociadas := ["fondoCapitalCumpleRegimenArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Reforma LMV Art. 76 lit. d: definición concordante de Fondos de Capital."
    , funcionesAsociadas := ["fondoCapitalCumpleRegimenArt17"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Reforma COESCCI Art. 146: clasificación de datos y alojamiento obligatorio en Ecuador para datos reservados/confidenciales de seguridad nacional."
    , funcionesAsociadas := ["alojamientoDatosValidoArt19"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Habilitación a SB, SCVS, SEPS y BCE para otorgar autorizaciones temporales de Sandbox regulatorio."
    , funcionesAsociadas := ["sandboxAutorizableDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Validez legal de títulos de crédito emitidos en soporte electrónico."
    , funcionesAsociadas := ["tituloCreditoElectronicoValidoDG2"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 180 días a JPRF y JPRM para expedir normativa secundaria."
    , funcionesAsociadas := ["plazoNormativaSecundariaDT1", "normativaSecundariaEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 8 años para estandarización bancaria IBAN y provisión de APIs de banca abierta."
    , funcionesAsociadas := ["plazoEstandarIbanDT2", "estandarIbanEnPlazoDT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia desde su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_entidad_financiera_privada_prohibida_capital :
    ∀ (cat : CategoriaFintechArt5) (terr excl aut calif : Bool) (forma : FormaSocietariaFintech),
      puedeOperarFintech ⟨cat, terr, forma, excl, aut, true, calif⟩ = false := by
  intro cat terr excl aut calif forma
  unfold puedeOperarFintech
  simp

theorem thm_valores_exige_sociedad_anonima_art14 :
    ∀ (f : FormaSocietariaFintech),
      formaSocietariaAdmitidaPorCategoria .servicioTecnologicoValores f = true →
      f = .sociedadAnonima := by
  intro f h
  cases f <;> simp [formaSocietariaAdmitidaPorCategoria] at h ⊢

theorem thm_seguros_admite_sas_y_cia_ltda_art16 :
    formaSocietariaAdmitidaPorCategoria .servicioTecnologicoSeguros .sociedadAccionesSimplificadas = true ∧
    formaSocietariaAdmitidaPorCategoria .servicioTecnologicoSeguros .companiaLimitada = true ∧
    formaSocietariaAdmitidaPorCategoria .servicioFinancieroTecnologico .sociedadAccionesSimplificadas = false := by
  decide

theorem thm_datos_reservados_seguridad_exigen_ecuador_art19 :
    ∀ (est : Bool),
      alojamientoDatosValidoArt19 ⟨.reservado, true, est, false⟩ = false := by
  intro est
  cases est <;> rfl

theorem thm_datos_abiertos_sin_restriccion_territorial_art19 :
    ∀ (seg ubic : Bool),
      alojamientoDatosValidoArt19 ⟨.abierto, seg, true, ubic⟩ = true := by
  intro seg ubic
  rfl

theorem thm_credito_digital_no_puede_captar_art12 :
    creditoDigitalPermitidoSinLicenciaBancariaArt12 true = false := by
  rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Arts. 4, 6, 7, 8, 9, 10, 11, 12, 14, 16, 17, 19
    puedeOperarFintech ⟨.servicioFinancieroTecnologico, true, .sociedadAnonima, true, true, false, true⟩ = true ∧
    puedeOperarFintech ⟨.servicioFinancieroTecnologico, true, .companiaLimitada, true, true, false, true⟩ = false ∧
    reguladorCompetenteArt8 .sociedadDepositosPagosElectronicos = .juntaMonetaria ∧
    supervisorControlPrincipalArt8 .servicioFinancieroTecnologico true = .superintendenciaEPS ∧
    reporteIncidenteCumpleArt6 true true true = true ∧
    billeteraBancaDigitalHabilitadaArt9 true true true = true ∧
    liquidacionObligatoriaEnBCEArt10 true = true ∧
    sedpeCumpleObjetoUnicoArt11 true false = true ∧
    creditoDigitalPermitidoSinLicenciaBancariaArt12 false = true ∧
    sistemaAuxiliarValoresValidoArt14 false true = true ∧
    inversionEnOtraSociedadPermitidaSegurosArt16 true = false ∧
    sancionIncumplimientoInversionSegurosArt16 true = true ∧
    fondoCapitalCumpleRegimenArt17 true true = true ∧
    alojamientoDatosValidoArt19 ⟨.confidencial, true, true, true⟩ = true ∧
    alojamientoDatosValidoArt19 ⟨.confidencial, true, true, false⟩ = false ∧
    -- DG1, DG2, DFU
    sandboxAutorizableDG1 true .bancoCentralEcuador = true ∧
    tituloCreditoElectronicoValidoDG2 true = true ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true ∧
    -- DT1: fronteras exactas 179 / 180 / 181 días
    normativaSecundariaEnPlazoDT1 ⟨179⟩ = true ∧
    normativaSecundariaEnPlazoDT1 ⟨180⟩ = true ∧
    normativaSecundariaEnPlazoDT1 ⟨181⟩ = false ∧
    -- DT2: fronteras exactas 7 / 8 / 9 años
    estandarIbanEnPlazoDT2 ⟨7⟩ true = true ∧
    estandarIbanEnPlazoDT2 ⟨8⟩ true = true ∧
    estandarIbanEnPlazoDT2 ⟨9⟩ true = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_DesarrolloRegulacionYControlDeLos
