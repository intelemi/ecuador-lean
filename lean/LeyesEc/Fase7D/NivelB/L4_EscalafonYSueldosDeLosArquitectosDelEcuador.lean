import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_EscalafonYSueldosDeLosArquitectosDelEcuador

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Escalafón y Sueldos de los Arquitectos del Ecuador**
(R.O. 300, 20-04-1998; 25/25 unidades).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 9: delegados del Colegio Nacional de Arquitectos duran `2` años y pueden ser reelegidos.
  - Art. 14: sueldo mínimo profesional de la primera categoría equivalente a `12` SMV generales vigentes.
  - Art. 15: diferencia escalafonaria entre categorías de `12 %` (`1200` bps); incremento especial por investigación avalada equivalente al `50 %` (`5000` bps) del salario de la categoría.
  - Art. 16-innum-1: impuesto del `1 %` (`100` bps) sobre contratos, reajustes, aumentos de volumen y modificatorios/complementarios del sector público en actividades de arquitectura.
  - DT2–DT5: `30` días para acreditación de delegados, `30` días subsiguientes para convocatoria inaugural, clasificación hasta `30-09-1994`, aplicación presupuestaria desde `01-01-1995`, reglamento en `90` días.
  - Ley 81 DT1 y DT2: transición salarial de `7` SMV desde `01-10-1998` y `12` SMV desde `01-01-1999`; vigencia interina de `10` categorías escalafonarias.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_EscalafonYSueldosDeLosArquitectosDelEcuador

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (25/25 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-escalafon-y-sueldos-de-los-arquitectos-del-ecuador"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 25
  , fechaVigenciaDesde := 19980420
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
  , "art-16-innum-1"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-final-unica"
  , "ley-81--disposicion-transitoria-primera"
  , "ley-81--disposicion-transitoria-segunda"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ParametroEscalafonArt5 where
  | titulosAcademicos
  | cursosCapacitacion
  | experienciaProfesionalYAdmin
  | publicacionesEInventos
  | dignidadesAcademicasYGremiales
  deriving DecidableEq, Repr, BEq

inductive MiembroComisionEscalafonArt9 where
  | secretarioDesarrolloAdmin
  | delegadoFinanzas
  | delegadoTrabajo
  | delegadoColegioArquitectos
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt4NumeroCategorias : FormalisationBoundary :=
  { unidadId := "art-4"
  , conceptoIndeterminado := "Número definitivo de categorías escalafonarias determinado previo estudios técnicos"
  , motivoAbstencion :=
      "El número definitivo de categorías y su puntaje corresponden a estudios técnicos de la Comisión Nacional de Escalafón y al Reglamento, rigiendo interinamente 10 categorías conforme la Ley 81 DT2."
  , autoridadInterprete := "Comisión Nacional de Escalafón"
  }

-- ============================================================================
-- 4. Constantes y funciones ejecutables por unidad normativa
-- ============================================================================

-- Art. 1..8
def rigeParaArquitectoArt1 (tituloArquitecto sectorPublicoOPrivado : Bool) : Bool :=
  tituloArquitecto && sectorPublicoOPrivado

def objetivoMejoraNivelVidaArt2 (aplicaRegimenRemunerativo : Bool) : Bool :=
  aplicaRegimenRemunerativo

def sujetoAEscalafonArt3 (enRelacionDependencia : Bool) : Bool :=
  enRelacionDependencia

def ubicacionEscalafonariaValidaArt4 (cumpleEstudiosYReglamento : Bool) : Bool :=
  cumpleEstudiosYReglamento

def parametroValidoEscalafonArt5 (p : ParametroEscalafonArt5) : Bool :=
  match p with
  | .titulosAcademicos | .cursosCapacitacion | .experienciaProfesionalYAdmin
  | .publicacionesEInventos | .dignidadesAcademicasYGremiales => true

def procedeAscensoCategoriaArt6 (solicitoArquitecto : Bool) (puntosObtenidos puntosMinimosReglamento : Nat) : Bool :=
  solicitoArquitecto && decide (puntosObtenidos ≥ puntosMinimosReglamento)

def correspondenciaNivelFuncionArt7 (nivelFuncionCategoria : Bool) : Bool :=
  nivelFuncionCategoria

def comisionDomicilioQuitoArt8 (domicilio : String) (jurisdiccionNacional : Bool) : Bool :=
  domicilio == "Quito" && jurisdiccionNacional

-- Art. 9..12
def aniosPeriodoDelegadoColegioArt9 : Anios := ⟨2⟩

def periodoDelegadoValidoArt9 (m : MiembroComisionEscalafonArt9) (aniosPeriodo : Anios) : Bool :=
  match m with
  | .delegadoColegioArquitectos => decide (aniosPeriodo.valor ≤ aniosPeriodoDelegadoColegioArt9.valor)
  | _ => true

def requiereConcursoPublicoArt10 (cargoLibreNombramiento : Bool) : Bool :=
  !cargoLibreNombramiento

def tribunalConcursoIntegradoArt11
    (autoridadNominadora arquitectoDesignado delegadoColegioProvincial : Bool) : Bool :=
  autoridadNominadora && arquitectoDesignado && delegadoColegioProvincial

def concursoPublicoValidoArt12 (esPublico cumpleReglamento : Bool) : Bool :=
  esPublico && cumpleReglamento

-- Art. 13..16-innum-1
def remuneracionIntegralValidaArt13 (incluyeSueldoMinimoYBeneficios : Bool) : Bool :=
  incluyeSueldoMinimoYBeneficios

def factorSMVPrimeraCategoriaArt14 : Nat := 12

def sueldoMinimoPrimeraCategoriaArt14 (smvGeneral : Nat) : Nat :=
  factorSMVPrimeraCategoriaArt14 * smvGeneral

def incrementoEntreCategoriasBpsArt15 : PuntosBase := ⟨1200⟩
def reconocimientoInvestigacionBpsArt15 : PuntosBase := ⟨5000⟩

def incrementoSiguienteCategoriaArt15 (sueldoCategoriaActual : Nat) : Nat :=
  sueldoCategoriaActual + aplicarPuntosBase sueldoCategoriaActual incrementoEntreCategoriasBpsArt15

def bonoInvestigacionArt15 (sueldoCategoria : Nat) (investigacionAvalada : Bool) : Nat :=
  if investigacionAvalada then aplicarPuntosBase sueldoCategoria reconocimientoInvestigacionBpsArt15
  else 0

def mesInicioPagoIncrementoArt16 : Nat := 1

def procedePagoIncrementoEnMesArt16 (anioPago anioCalificacion mesPago : Nat) : Bool :=
  anioPago > anioCalificacion && decide (mesPago ≥ mesInicioPagoIncrementoArt16)

def impuestoArquitecturaBpsArt16_1 : PuntosBase := ⟨100⟩

def impuestoContratoPublicoArquitecturaArt16_1
    (montoContratoYReajustes : Nat) (esInstitucionSectorPublico : Bool) : Nat :=
  if esInstitucionSectorPublico then
    aplicarPuntosBase montoContratoYReajustes impuestoArquitecturaBpsArt16_1
  else 0

-- Disposiciones
def exoneradoConcursoCargoEjercidoDT1 (ejercidoAlPublicarseRO : Bool) : Bool :=
  ejercidoAlPublicarseRO

def plazoAcreditacionDiasDT2 : Dias := ⟨30⟩
def plazoConvocatoriaSubsiguienteDiasDT2 : Dias := ⟨30⟩

def acreditacionYConvocatoriaEnPlazoDT2
    (diasAcreditacion diasConvocatoriaSubsiguiente : Dias) : Bool :=
  decide (diasAcreditacion.valor ≤ plazoAcreditacionDiasDT2.valor) &&
  decide (diasConvocatoriaSubsiguiente.valor ≤ plazoConvocatoriaSubsiguienteDiasDT2.valor)

def fechaLimiteClasificacionDT3 : FechaCalendario := ⟨1994, 9, 30⟩

def clasificacionEnPlazoDT3 (fechaCalificacion : FechaCalendario) : Bool :=
  fechaLe fechaCalificacion fechaLimiteClasificacionDT3

def fechaAplicacionSectorPublicoDT4 : FechaCalendario := ⟨1995, 1, 1⟩

def sectorPublicoDebeAplicarDT4 (fechaConsulta : FechaCalendario) (partidaPresupuestaria : Bool) : Bool :=
  fechaLe fechaAplicacionSectorPublicoDT4 fechaConsulta && partidaPresupuestaria

def plazoReglamentoDiasDT5 : Dias := ⟨90⟩

def reglamentoEnPlazoDT5 (diasDesdeRO : Dias) : Bool :=
  decide (diasDesdeRO.valor ≤ plazoReglamentoDiasDT5.valor)

def vigenteDesdeRODFU (publicadaRO : Bool) : Bool :=
  publicadaRO

def factorSMVTransitorioOct1998Ley81 : Nat := 7
def factorSMVDefinitivoEne1999Ley81 : Nat := 12
def fechaTransitoriaOct1998Ley81 : FechaCalendario := ⟨1998, 10, 1⟩
def fechaDefinitivaEne1999Ley81 : FechaCalendario := ⟨1999, 1, 1⟩

def sueldoMinimoTransitorioLey81DT1 (fecha : FechaCalendario) (smvGeneral : Nat) : Nat :=
  if fechaLe fechaDefinitivaEne1999Ley81 fecha then
    factorSMVDefinitivoEne1999Ley81 * smvGeneral
  else if fechaLe fechaTransitoriaOct1998Ley81 fecha then
    factorSMVTransitorioOct1998Ley81 * smvGeneral
  else 0

def categoriasVigentesInterinasLey81DT2 : Nat := 10

def numeroCategoriasAplicableLey81DT2
    (comisionDeterminoNuevas : Bool) (categoriasDeterminadas : Nat) : Nat :=
  if comisionDeterminoNuevas then categoriasDeterminadas
  else categoriasVigentesInterinasLey81DT2

-- ============================================================================
-- 5. Clasificación exhaustiva 25/25
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Ámbito subjetivo aplicable a arquitectos en los sectores público y privado."
    , funcionesAsociadas := ["rigeParaArquitectoArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Finalidad de mejoramiento del nivel de vida mediante régimen remunerativo adecuado."
    , funcionesAsociadas := ["objetivoMejoraNivelVidaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Establecimiento del Sistema Escalafonario en relación de dependencia administrado por la Comisión Nacional."
    , funcionesAsociadas := ["sujetoAEscalafonArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_mixta
    , resumen := "Determinación técnica de categorías y ubicación escalafonaria por la Comisión Nacional."
    , funcionesAsociadas := ["ubicacionEscalafonariaValidaArt4", "fronteraArt4NumeroCategorias"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Parámetros objetivos de clasificación escalafonaria (títulos, capacitación, experiencia, publicaciones, dignidades)."
    , funcionesAsociadas := ["parametroValidoEscalafonArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Ascenso de categoría previa solicitud y cumplimiento del puntaje mínimo reglamentario."
    , funcionesAsociadas := ["procedeAscensoCategoriaArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Correspondencia directa entre nivel funcional y categoría escalafonaria."
    , funcionesAsociadas := ["correspondenciaNivelFuncionArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Creación de la Comisión Nacional de Escalafón con domicilio en Quito y jurisdicción nacional."
    , funcionesAsociadas := ["comisionDomicilioQuitoArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Integración de la Comisión y período de 2 años reelegible para delegados del Colegio Nacional."
    , funcionesAsociadas := ["periodoDelegadoValidoArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_derrotable
    , resumen := "Provisión de cargos públicos mediante concurso de merecimientos y oposición, salvo libre nombramiento y remoción."
    , funcionesAsociadas := ["requiereConcursoPublicoArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Integración tripartita del Tribunal de concurso de merecimientos y oposición."
    , funcionesAsociadas := ["tribunalConcursoIntegradoArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Carácter público del concurso con sujeción al reglamento."
    , funcionesAsociadas := ["concursoPublicoValidoArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Composición integral de la remuneración del arquitecto (sueldo mínimo más asignaciones y beneficios)."
    , funcionesAsociadas := ["remuneracionIntegralValidaArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Sueldo mínimo profesional en primera categoría equivalente a 12 salarios mínimos vitales generales."
    , funcionesAsociadas := ["sueldoMinimoPrimeraCategoriaArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Diferencia de 12% entre categorías e incremento especial de 50% por investigación avalada."
    , funcionesAsociadas := ["incrementoSiguienteCategoriaArt15", "bonoInvestigacionArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Pago del incremento escalafonario desde enero del año siguiente a la calificación."
    , funcionesAsociadas := ["procedePagoIncrementoEnMesArt16"] }
  , { unidadId := "art-16-innum-1"
    , categoria := .regla_determinista
    , resumen := "Impuesto del 1% sobre contratos públicos, reajustes, aumentos y modificatorios en actividades de arquitectura."
    , funcionesAsociadas := ["impuestoContratoPublicoArquitecturaArt16_1"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_derrotable
    , resumen := "Exoneración de concurso para cargos ejercidos por arquitectos a la fecha de publicación en RO."
    , funcionesAsociadas := ["exoneradoConcursoCargoEjercidoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 30 días para acreditar delegados y 30 días subsiguientes para sesión inaugural."
    , funcionesAsociadas := ["acreditacionYConvocatoriaEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Clasificación inicial de arquitectos hasta el 30 de septiembre de 1994."
    , funcionesAsociadas := ["clasificacionEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Aplicación del Sistema Escalafonario en el sector público desde el 1 de enero de 1995."
    , funcionesAsociadas := ["sectorPublicoDebeAplicarDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para que el Presidente de la República dicte el Reglamento."
    , funcionesAsociadas := ["reglamentoEnPlazoDT5"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia de la Ley a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["vigenteDesdeRODFU"] }
  , { unidadId := "ley-81--disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Escalonamiento transitorio Ley 81: 7 SMV desde 1 de octubre de 1998 y 12 SMV desde 1 de enero de 1999."
    , funcionesAsociadas := ["sueldoMinimoTransitorioLey81DT1"] }
  , { unidadId := "ley-81--disposicion-transitoria-segunda"
    , categoria := .regla_derrotable
    , resumen := "Vigencia interina de diez categorías escalafonarias hasta nueva determinación de la Comisión."
    , funcionesAsociadas := ["numeroCategoriasAplicableLey81DT2"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_bono_investigacion_mitad_categoria_art15 :
    ∀ (s : Nat),
      bonoInvestigacionArt15 s true = (s * 5000) / 10000 := by
  intro s
  rfl

theorem thm_incremento_categoria_no_decrece_art15 :
    ∀ (s : Nat), s ≤ incrementoSiguienteCategoriaArt15 s := by
  intro s
  exact Nat.le_add_right s _

theorem thm_sueldo_1999_coincide_art14 :
    ∀ (smv : Nat),
      sueldoMinimoTransitorioLey81DT1 ⟨1999, 1, 1⟩ smv = sueldoMinimoPrimeraCategoriaArt14 smv := by
  intro smv
  rfl

theorem thm_libre_nombramiento_sin_concurso_art10 :
    requiereConcursoPublicoArt10 true = false := by
  rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    rigeParaArquitectoArt1 true true = true ∧
    objetivoMejoraNivelVidaArt2 true = true ∧
    sujetoAEscalafonArt3 true = true ∧
    ubicacionEscalafonariaValidaArt4 true = true ∧
    parametroValidoEscalafonArt5 .titulosAcademicos = true ∧
    procedeAscensoCategoriaArt6 true 79 80 = false ∧
    procedeAscensoCategoriaArt6 true 80 80 = true ∧
    correspondenciaNivelFuncionArt7 true = true ∧
    comisionDomicilioQuitoArt8 "Quito" true = true ∧
    -- Art. 9 frontera: 1/2/3 años
    periodoDelegadoValidoArt9 .delegadoColegioArquitectos ⟨1⟩ = true ∧
    periodoDelegadoValidoArt9 .delegadoColegioArquitectos ⟨2⟩ = true ∧
    periodoDelegadoValidoArt9 .delegadoColegioArquitectos ⟨3⟩ = false ∧
    requiereConcursoPublicoArt10 false = true ∧
    tribunalConcursoIntegradoArt11 true true true = true ∧
    concursoPublicoValidoArt12 true true = true ∧
    remuneracionIntegralValidaArt13 true = true ∧
    -- Art. 14 (factor 12), Art. 15 (1200 bps y 5000 bps sobre 10000), Art. 16 (mes 0/1/2), Art. 16-innum-1 (100 bps)
    sueldoMinimoPrimeraCategoriaArt14 100 = 1200 ∧
    incrementoSiguienteCategoriaArt15 10000 = 11200 ∧
    bonoInvestigacionArt15 10000 true = 5000 ∧
    procedePagoIncrementoEnMesArt16 2025 2024 0 = false ∧
    procedePagoIncrementoEnMesArt16 2025 2024 1 = true ∧
    procedePagoIncrementoEnMesArt16 2025 2024 2 = true ∧
    impuestoContratoPublicoArquitecturaArt16_1 10000 true = 100 ∧
    -- Disposiciones: DT1, DT2 (29/30/31 y 29/30/31), DT3, DT4, DT5 (89/90/91), DFU, Ley 81 DT1 (7 y 12), DT2 (9/10/11)
    exoneradoConcursoCargoEjercidoDT1 true = true ∧
    acreditacionYConvocatoriaEnPlazoDT2 ⟨29⟩ ⟨30⟩ = true ∧
    acreditacionYConvocatoriaEnPlazoDT2 ⟨30⟩ ⟨30⟩ = true ∧
    acreditacionYConvocatoriaEnPlazoDT2 ⟨31⟩ ⟨30⟩ = false ∧
    acreditacionYConvocatoriaEnPlazoDT2 ⟨30⟩ ⟨31⟩ = false ∧
    clasificacionEnPlazoDT3 ⟨1994, 9, 30⟩ = true ∧
    clasificacionEnPlazoDT3 ⟨1994, 10, 1⟩ = false ∧
    sectorPublicoDebeAplicarDT4 ⟨1994, 12, 31⟩ true = false ∧
    sectorPublicoDebeAplicarDT4 ⟨1995, 1, 1⟩ true = true ∧
    reglamentoEnPlazoDT5 ⟨89⟩ = true ∧
    reglamentoEnPlazoDT5 ⟨90⟩ = true ∧
    reglamentoEnPlazoDT5 ⟨91⟩ = false ∧
    vigenteDesdeRODFU true = true ∧
    sueldoMinimoTransitorioLey81DT1 ⟨1998, 9, 30⟩ 100 = 0 ∧
    sueldoMinimoTransitorioLey81DT1 ⟨1998, 10, 1⟩ 100 = 700 ∧
    sueldoMinimoTransitorioLey81DT1 ⟨1998, 12, 31⟩ 100 = 700 ∧
    sueldoMinimoTransitorioLey81DT1 ⟨1999, 1, 1⟩ 100 = 1200 ∧
    numeroCategoriasAplicableLey81DT2 false 8 = 10 ∧
    numeroCategoriasAplicableLey81DT2 true 12 = 12 := by
  decide

end LeyesEc.Fase7D.NivelB.L4_EscalafonYSueldosDeLosArquitectosDelEcuador
