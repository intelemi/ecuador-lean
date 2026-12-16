import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_DefensaYDesarrolloDelTrabajadorAutonomoYDelComerci

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin axiomas externos)
de la **Ley de Defensa y Desarrollo del Trabajador Autónomo y del Comerciante Minorista**
(R.O. Tercer Suplemento 211, 16-12-2022; última reforma 08-11-2024; 19/19 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 3 fija el tope de capital de operación de hasta `36` SBU del trabajador privado para
    trabajadores autónomos y comerciantes minoristas, sin relación de dependencia.
  - Art. 9 fija líneas de financiamiento preferenciales hasta por `25` SBU para sujetos
    debidamente registrados en el Sistema Nacional de Información y Registro.
  - Art. 11 consta en el corpus con `estado = "inconstitucional"`, por lo que se clasifica
    como `.no_operativa` sin funciones asociadas.
  - Disposiciones Transitorias Primera (`6` meses), Segunda (`12` meses) y Tercera (`90` días)
    se modelan con sus plazos exactos.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_DefensaYDesarrolloDelTrabajadorAutonomoYDelComerci

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (19/19 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-defensa-y-desarrollo-del-trabajador-autonomo-y-del-comerci"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 19
  , fechaVigenciaDesde := 20221216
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
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive CategoriaSujetoArt3 where
  | trabajadorAutonomo
  | comercianteMinorista
  deriving DecidableEq, Repr, BEq

inductive FormaAsociativaArt7 where
  | comunitaria
  | gremial
  | cooperativista
  | familiar
  | autonoma
  | mixta
  deriving DecidableEq, Repr, BEq

inductive ModalidadCreditoArt9 where
  | individual
  | colectiva
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Frontera explícita de abstención
-- ============================================================================

def fronteraArt14GravedadSancion : FormalisationBoundary :=
  { unidadId := "art-14"
  , conceptoIndeterminado := "Gravedad de la vulneración de derechos cometida por servidor público"
  , motivoAbstencion :=
      "La dosimetría disciplinaria en sumario administrativo según la gravedad del caso exige valoración fáctica de la autoridad nominadora conforme a la LOSEP."
  , autoridadInterprete := "Autoridad nominadora competente previo sumario administrativo"
  }

-- ============================================================================
-- 4. Constantes y funciones ejecutables por unidad normativa
-- ============================================================================

-- Art. 1 y Art. 2
def aplicaAmbitoTerritorialArt1 (esPersonaNatural enTerritorioNacional actividadAutonomaOMinorista : Bool) : Bool :=
  esPersonaNatural && enTerritorioNacional && actividadAutonomaOMinorista

-- Art. 3: tope de capital de operación <= 36 SBU
def topeCapitalOperacionSBUArt3 : SBU := ⟨36⟩

def calificaSujetoLeyArt3
    (_cat : CategoriaSujetoArt3) (esPersonaNatural sinRelacionDependencia actividadPersonal : Bool)
    (capitalOperacion : SBU) : Bool :=
  esPersonaNatural && sinRelacionDependencia && actividadPersonal &&
    decide (capitalOperacion.cantidad ≤ topeCapitalOperacionSBUArt3.cantidad)

-- Art. 4 y Art. 5
def derechosEjerciblesArt4
    (usaEspacioGAD autorizadoSillaVacia accesoSeguridadSocial : Bool) : Bool :=
  usaEspacioGAD && (autorizadoSillaVacia || accesoSeguridadSocial)

def cumpleObligacionesArt5
    (cumpleOrdenamientoGAD respetaNormasCalidadYPrecios registradoSNIR : Bool) : Bool :=
  cumpleOrdenamientoGAD && respetaNormasCalidadYPrecios && registradoSNIR

-- Art. 6, Art. 7 y Art. 8
def gadRegulaEspacioPublicoArt6 (normativaGADReconoce regulaEspaciosAdecuados : Bool) : Bool :=
  normativaGADReconoce && regulaEspaciosAdecuados

def politicaPublicaEstadoArt7
    (coordinaMinisterioGAD ejecutaPlanYCapacitacion mantieneSistemaRegistro : Bool)
    (_forma : FormaAsociativaArt7) : Bool :=
  coordinaMinisterioGAD && ejecutaPlanYCapacitacion && mantieneSistemaRegistro

def presupuestoInfraestructuraGADArt8
    (incluyePartidaPresupuestoAnual tieneServiciosBasicos socializadoConSector : Bool) : Bool :=
  incluyePartidaPresupuestoAnual && tieneServiciosBasicos && socializadoConSector

-- Art. 9: financiamiento preferencial hasta 25 SBU
def topeCreditoPreferencialSBUArt9 : SBU := ⟨25⟩

def procedeCreditoPreferencialArt9
    (entidadPublica registradoEnSNIR cumpleRequisitosReglamento : Bool)
    (_modalidad : ModalidadCreditoArt9) (montoSolicitado : SBU) : Bool :=
  entidadPublica && registradoEnSNIR && cumpleRequisitosReglamento &&
    decide (montoSolicitado.cantidad ≤ topeCreditoPreferencialSBUArt9.cantidad)

-- Art. 10
def preferenciaBonoViviendaArt10 (registradoEnSNIR : Bool) : Bool :=
  registradoEnSNIR

-- Art. 12 y Art. 13
def prohibidaConfiscacionArt12 (enEspacioAutorizado cumpleNormativaGAD : Bool) : Bool :=
  enEspacioAutorizado && cumpleNormativaGAD

def actoNormativoValidoArt12 (disminuyeOMenoscabaDerechos : Bool) : Bool :=
  !disminuyeOMenoscabaDerechos

def actividadPermitidaArt13 (bienesProhibidosPorLey bienesDudosaProcedencia : Bool) : Bool :=
  !bienesProhibidosPorLey && !bienesDudosaProcedencia

-- Art. 14 y Art. 15
def sancionServidorPublicoArt14 (vulneroDerechosOInobservoLey sumarioAdministrativoPrevio : Bool) : Bool :=
  vulneroDerechosOInobservoLey && sumarioAdministrativoPrevio

def sancionGADValidaArt15 (respetaDebidoProceso conformeReglamentacion : Bool) : Bool :=
  respetaDebidoProceso && conformeReglamentacion

-- Disposiciones Transitorias (6 meses, 12 meses, 90 días) y Final
def plazoArmonizacionGADDTP : Meses := ⟨6⟩
def plazoProgramaYSistemaDTS : Meses := ⟨12⟩
def plazoReglamentoDTT : Dias := ⟨90⟩

def armonizacionGADEnPlazoDTP (mesesDesdeVigencia : Meses) : Bool :=
  decide (mesesDesdeVigencia.valor ≤ plazoArmonizacionGADDTP.valor)

def programaYRegistroEnPlazoDTS (mesesDesdeVigencia : Meses) : Bool :=
  decide (mesesDesdeVigencia.valor ≤ plazoProgramaYSistemaDTS.valor)

def reglamentoEnPlazoDTT (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoReglamentoDTT.valor)

def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaConsulta fechaRO : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaRO fechaConsulta

-- ============================================================================
-- 5. Clasificación exhaustiva 19/19
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Ámbito subjetivo y territorial: personas naturales dedicadas al trabajo autónomo o comercio minorista en el territorio nacional."
    , funcionesAsociadas := ["aplicaAmbitoTerritorialArt1"] }
  , { unidadId := "art-2"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo de regulación, fomento, incentivo y garantía de actividades productivas y comerciales del sector."
    , funcionesAsociadas := [] }
  , { unidadId := "art-3"
    , categoria := .definicion
    , resumen := "Definiciones legales de trabajador autónomo y comerciante minorista sin dependencia y con capital de operación ≤ 36 SBU."
    , funcionesAsociadas := ["topeCapitalOperacionSBUArt3", "calificaSujetoLeyArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_mixta
    , resumen := "Catálogo de derechos: trabajo en espacios adecuados, capacitación gratuita, seguridad social, financiamiento, vivienda y silla vacía."
    , funcionesAsociadas := ["derechosEjerciblesArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Obligaciones de ordenamiento espacial GAD, preferencia de producción nacional, control, calidad/precios y registro en el SNIR."
    , funcionesAsociadas := ["cumpleObligacionesArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Garantía estatal de cumplimiento, acceso a acciones judiciales/administrativas y regulación GAD de espacios públicos."
    , funcionesAsociadas := ["gadRegulaEspacioPublicoArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_mixta
    , resumen := "Políticas públicas del ministerio rector en coordinación con GAD y creación del Sistema Nacional de Información y Registro."
    , funcionesAsociadas := ["politicaPublicaEstadoArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Deber de los GAD de incluir partidas presupuestarias anuales e infraestructura con servicios básicos previa socialización."
    , funcionesAsociadas := ["presupuestoInfraestructuraGADArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Líneas de crédito preferenciales del sector financiero público hasta por 25 SBU para personas registradas en el SNIR."
    , funcionesAsociadas := ["topeCreditoPreferencialSBUArt9", "procedeCreditoPreferencialArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Preferencia en la asignación del bono de vivienda para trabajadores autónomos y comerciantes minoristas registrados."
    , funcionesAsociadas := ["preferenciaBonoViviendaArt10"] }
  , { unidadId := "art-11"
    , categoria := .no_operativa
    , resumen := "Disposición declarada inconstitucional sin efecto operativo vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-12"
    , categoria := .regla_derrotable
    , resumen := "Prohibición de confiscación o decomiso en espacios autorizados cumpliendo normativa GAD, y nulidad de actos regresivos."
    , funcionesAsociadas := ["prohibidaConfiscacionArt12", "actoNormativoValidoArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Prohibición de producir, distribuir o comercializar bienes o servicios prohibidos por ley o de dudosa procedencia."
    , funcionesAsociadas := ["actividadPermitidaArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_mixta
    , resumen := "Sanción disciplinaria a servidores públicos que vulneren la ley, previo sumario administrativo conforme a la LOSEP."
    , funcionesAsociadas := ["sancionServidorPublicoArt14", "fronteraArt14GravedadSancion"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Potestad sancionadora de los órganos competentes de los GAD con observancia obligatoria del debido proceso."
    , funcionesAsociadas := ["sancionGADValidaArt15"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 6 meses para que los GAD armonicen su normativa jurídica."
    , funcionesAsociadas := ["plazoArmonizacionGADDTP", "armonizacionGADEnPlazoDTP"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 12 meses para implementar el Programa Nacional de Capacitación y el Sistema Nacional de Información y Registro."
    , funcionesAsociadas := ["plazoProgramaYSistemaDTS", "programaYRegistroEnPlazoDTS"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días posteriores a la publicación para que el Presidente de la República expida el Reglamento."
    , funcionesAsociadas := ["plazoReglamentoDTT", "reglamentoEnPlazoDTT"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia de la ley a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_exceso_capital_excluye_sujeto_art3 :
    ∀ (cat : CategoriaSujetoArt3) (nat sinDep act : Bool) (cap : SBU),
      cap.cantidad > 36 →
      calificaSujetoLeyArt3 cat nat sinDep act cap = false := by
  intro cat nat sinDep act cap hgt
  unfold calificaSujetoLeyArt3 topeCapitalOperacionSBUArt3
  have hdec : decide (cap.cantidad ≤ 36) = false := decide_eq_false (by omega)
  simp [hdec]

theorem thm_credito_sin_registro_improcedente_art9 :
    ∀ (pub req : Bool) (m : ModalidadCreditoArt9) (monto : SBU),
      procedeCreditoPreferencialArt9 pub false req m monto = false := by
  intro pub req m monto
  unfold procedeCreditoPreferencialArt9
  simp

theorem thm_bienes_prohibidos_siempre_vedados_art13 :
    ∀ (dudosa : Bool),
      actividadPermitidaArt13 true dudosa = false := by
  intro dudosa
  rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    aplicaAmbitoTerritorialArt1 true true true = true ∧
    -- Art. 3 frontera 35/36/37 SBU
    calificaSujetoLeyArt3 .trabajadorAutonomo true true true ⟨35⟩ = true ∧
    calificaSujetoLeyArt3 .comercianteMinorista true true true ⟨36⟩ = true ∧
    calificaSujetoLeyArt3 .comercianteMinorista true true true ⟨37⟩ = false ∧
    -- Art. 4 - 8
    derechosEjerciblesArt4 true true false = true ∧
    cumpleObligacionesArt5 true true true = true ∧
    gadRegulaEspacioPublicoArt6 true true = true ∧
    politicaPublicaEstadoArt7 true true true .cooperativista = true ∧
    presupuestoInfraestructuraGADArt8 true true true = true ∧
    -- Art. 9 frontera 24/25/26 SBU
    procedeCreditoPreferencialArt9 true true true .individual ⟨24⟩ = true ∧
    procedeCreditoPreferencialArt9 true true true .colectiva ⟨25⟩ = true ∧
    procedeCreditoPreferencialArt9 true true true .individual ⟨26⟩ = false ∧
    -- Art. 10 - 15
    preferenciaBonoViviendaArt10 true = true ∧
    prohibidaConfiscacionArt12 true true = true ∧
    actoNormativoValidoArt12 true = false ∧
    actividadPermitidaArt13 false false = true ∧
    sancionServidorPublicoArt14 true true = true ∧
    sancionGADValidaArt15 true true = true ∧
    -- Disposiciones Transitorias fronteras 5/6/7 meses, 11/12/13 meses, 89/90/91 días
    armonizacionGADEnPlazoDTP ⟨5⟩ = true ∧
    armonizacionGADEnPlazoDTP ⟨6⟩ = true ∧
    armonizacionGADEnPlazoDTP ⟨7⟩ = false ∧
    programaYRegistroEnPlazoDTS ⟨11⟩ = true ∧
    programaYRegistroEnPlazoDTS ⟨12⟩ = true ∧
    programaYRegistroEnPlazoDTS ⟨13⟩ = false ∧
    reglamentoEnPlazoDTT ⟨89⟩ = true ∧
    reglamentoEnPlazoDTT ⟨90⟩ = true ∧
    reglamentoEnPlazoDTT ⟨91⟩ = false ∧
    leyVigenteDesdeRO true ⟨2022, 12, 16⟩ ⟨2022, 12, 16⟩ = true ∧
    leyVigenteDesdeRO true ⟨2022, 12, 15⟩ ⟨2022, 12, 16⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_DefensaYDesarrolloDelTrabajadorAutonomoYDelComerci
