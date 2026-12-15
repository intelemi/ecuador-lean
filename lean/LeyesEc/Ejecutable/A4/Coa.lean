-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Ejecutable.A3.CodigoCivil

namespace LeyesEc.Ejecutable.A4.Coa

open LeyesEc.Ejecutable
open LeyesEc.Ejecutable.A3.CodigoCivil

def slugCOA : String := "codigo-organico-administrativo"
def slugOptTramites : String := "ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini"

/-- EA09 (P0-10, P0-11, P1-17): dominio común de 12 combinaciones (clase x unidad) coincidente 1-a-1
    con Z3. La prohibición del art. 158 inc. 2 aplica únicamente a `.termino` y `.plazo`;
    un `.lapsoSinCalificar` (como art. 306 «dentro de 48 horas») NO es subsumido automáticamente. -/
inductive ClaseLapsoCOA where
  | termino
  | plazo
  | lapsoSinCalificar
  deriving Repr, DecidableEq, BEq

inductive UnidadTiempoCOA where
  | horas
  | dias
  | meses
  | anios
  deriving Repr, DecidableEq, BEq

def esValidoArt158COA : ClaseLapsoCOA → UnidadTiempoCOA → Bool
  | .termino, .dias => true
  | .plazo, .meses => true
  | .plazo, .anios => true
  | .lapsoSinCalificar, _ => true
  | _, _ => false

structure NormaLapsoCOA where
  articuloId : String
  clase : ClaseLapsoCOA
  unidad : UnidadTiempoCOA
  cantidad : Nat
  esActoPuramenteAdministrativo : Bool
  deriving Repr, DecidableEq, BEq

/-- Catálogo verificado de disposiciones del COA con inconsistencia respecto al art. 158 inc. 2
    (incluye art. 297 añadido por P0-11 y excluye art. 306 retirado por P0-10). -/
def anomaliasTipadoCOA : List NormaLapsoCOA :=
  [ ⟨"art-133", .plazo, .dias, 3, true⟩,
    ⟨"art-141", .plazo, .dias, 10, true⟩,
    ⟨"art-297", .plazo, .dias, 5, true⟩,
    ⟨"disposicion-transitoria-decima-primera", .plazo, .dias, 60, true⟩,
    ⟨"art-180", .termino, .horas, 48, false⟩,
    ⟨"art-189", .termino, .horas, 48, false⟩ ]

/-- Lapsos horarios sin calificación expresa de término/plazo (observados aparte, NO violación automática). -/
def lapsosNoCalificadosObservadosCOA : List NormaLapsoCOA :=
  [ ⟨"art-306", .lapsoSinCalificar, .horas, 48, true⟩ ]

/-- Controles conformes del COA (art. 224 término 10 días, art. 230 plazo 1 mes). -/
def controlesConformesCOA : List NormaLapsoCOA :=
  [ ⟨"art-224", .termino, .dias, 10, true⟩,
    ⟨"art-230", .plazo, .meses, 1, true⟩ ]

def buscarEnCatalogoCOA (aid : String) (cl : ClaseLapsoCOA) (un : UnidadTiempoCOA) : Option NormaLapsoCOA :=
  (anomaliasTipadoCOA ++ lapsosNoCalificadosObservadosCOA ++ controlesConformesCOA).find?
    (fun n => n.articuloId == aid && n.clase == cl && n.unidad == un)

/-- Silencio administrativo positivo (P0-08, COA arts. 207–210 + Opt. Trámites art. 17):
    - Evalúa primero exclusión de acceso a información pública.
    - Comprueba si existió notificación expresa TEMPESTIVA (`diaHabilNotif <= 30`).
    - Si el término de 30 días hábiles aún NO ha vencido (`!termino30dhVencido`), devuelve `.enCursoSinSilencio`
      (nunca califica nulidad de un acto presunto que aún no ha nacido!).
    - Si venció el término sin notificación tempestiva (incluso si hubo notificación tardía en día 40,
      la cual conforme al art. 210 solo puede ser confirmatoria), recién entonces examina si el acto
      presunto incurre en vicio inconvalidable de nulidad (art. 207 inc. 4). -/
structure CasoSilencioCOA where
  termino30dhVencido : Bool
  diaHabilNotificacionExpresa : Option Nat
  esAccesoInfoPublica : Bool
  tieneVicioInconvalidable : Bool
  deriving Repr, DecidableEq, BEq

inductive ResultadoSilencioCOA where
  | noAplicaAccesoInfoPublica
  | resueltoTempestivamente
  | enCursoSinSilencio
  | inejecutableVicioNulidad
  | silencioPositivoEjecutable
  | silencioPositivoConNotifTardiaSoloConfirmatoriaArt210
  deriving Repr, DecidableEq, BEq

def evaluarSilencioAdministrativoCOA (c : CasoSilencioCOA) : ResultadoSilencioCOA :=
  if c.esAccesoInfoPublica then .noAplicaAccesoInfoPublica
  else
    let notifTempestiva : Bool := match c.diaHabilNotificacionExpresa with
      | some d => decide (d ≤ 30)
      | none => false
    if notifTempestiva then .resueltoTempestivamente
    else if !c.termino30dhVencido then .enCursoSinSilencio
    else if c.tieneVicioInconvalidable then .inejecutableVicioNulidad
    else
      match c.diaHabilNotificacionExpresa with
      | some _ => .silencioPositivoConNotifTardiaSoloConfirmatoriaArt210
      | none => .silencioPositivoEjecutable

/-- Prescripción de la potestad sancionadora (P1-14, COA art. 245):
    Escala 1/3/5 años civiles y distinción del hito de inicio (comisión, cese continuada, conocimiento oculta). -/
inductive GravedadInfraccionCOA where
  | leve
  | grave
  | muyGrave
  deriving Repr, DecidableEq, BEq

inductive TipoInfraccionInicioCOA where
  | instantaneaDesdeDiaSiguienteComision
  | continuadaDesdeDiaSiguienteCese
  | ocultaDesdeDiaSiguienteConocimiento
  deriving Repr, DecidableEq, BEq

def prescripcionSancionadoraCOAAnios : GravedadInfraccionCOA → Nat
  | .leve => 1
  | .grave => 3
  | .muyGrave => 5

/-- Caducidad de procedimientos iniciados de oficio (P1-13, COA arts. 208, 213 y 244):
    Se calcula sumando 2 meses civiles (`sumarMesesCivil`) a la fecha efectiva de expiración
    del plazo máximo aplicable (después de considerar eventuales suspensiones o ampliaciones). -/
def fechaCaducidadOficioCOA (fechaExpiracionPlazoMaximo : FechaCivil) : Option FechaCivil :=
  if !fechaCivilValida fechaExpiracionPlazoMaximo then none
  else some (sumarMesesCivil fechaExpiracionPlazoMaximo 2)

/-- Ampliación de términos o plazos (P1-12, COA art. 161):
    Incorpora perjuicio a terceros, disposición especial en contrario, oportunidad antes del
    vencimiento y prohibición para emisión/notificación del acto administrativo. -/
structure CasoAmpliacionCOA where
  original : Nat
  solicitado : Nat
  peticionYDecisionAntesVencimiento : Bool
  esEmisionONotificacionActo : Bool
  perjudicaTerceros : Bool
  existeDisposicionContraria : Bool
  deriving Repr, DecidableEq, BEq

def ampliacionAdmisibleCOA (c : CasoAmpliacionCOA) : Bool :=
  c.original > 0 &&
  (2 * c.solicitado <= c.original) &&
  c.peticionYDecisionAntesVencimiento &&
  (!c.esEmisionONotificacionActo) &&
  (!c.perjudicaTerceros) &&
  (!c.existeDisposicionContraria)

/-- Recursos administrativos COA (P2-06, arts. 224, 230, 232–234). -/
inductive CausalRevisionCOA232 where
  | causal1ErrorHecho (notificacionResolucion : Bool)
  | causal3DocumentosEsenciales
  | causal4ActosNulosODocFalsos
  deriving Repr, DecidableEq, BEq

def tiempoRevisionCOA232 : CausalRevisionCOA232 → Nat × UnidadTiempoCOA
  | .causal1ErrorHecho _ => (1, .anios)
  | .causal3DocumentosEsenciales => (20, .dias)
  | .causal4ActosNulosODocFalsos => (20, .dias)

/-- Recargo de ejecución sustitutoria (P2-07, COA art. 239): 20 % exacto en fracción `(gastos * 20, 100)`. -/
def recargoEjecucionSustitutoriaCOA239Racional (gastosCtv : Nat) : Nat × Nat :=
  (gastosCtv * 20, 100)

/-- Depósito de postura en remate coactivo en línea (P1-14, COA art. 301):
    - Exento del 10 % el órgano ejecutor con cargo a su crédito salvo que se hayan admitido
      tercerías coadyuvantes en audiencia única.
    - Devuelve fracción racional exacta `(numCentavos, 100)` sin redondeo arbitrario hacia arriba. -/
def depositoRemateCoactivoCOARacional (posturaCtv : Nat) (aPlazo esOrganoEjecutor hayTerceriasCoadyuvantes : Bool) :
    Option (Nat × Nat) :=
  if posturaCtv == 0 then none
  else if esOrganoEjecutor && (!aPlazo) && (!hayTerceriasCoadyuvantes) then
    some (0, 100)
  else
    let pct := if aPlazo then 15 else 10
    some (posturaCtv * pct, 100)

-- Teoremas verificados en el kernel de Lean 4 (COA + EA09)

theorem coa_ea09_catalogo_con_art297_y_art306_separado :
    anomaliasTipadoCOA.length = 6 ∧
    anomaliasTipadoCOA.any (fun n => n.articuloId == "art-297") = true ∧
    anomaliasTipadoCOA.all (fun n => !(esValidoArt158COA n.clase n.unidad)) = true ∧
    lapsosNoCalificadosObservadosCOA.all (fun n => esValidoArt158COA n.clase n.unidad) = true ∧
    (buscarEnCatalogoCOA "art-999" .plazo .dias).isNone = true := by
  decide +kernel

theorem coa_silencio_notificacion_tardia_y_nulidad_prematura :
    evaluarSilencioAdministrativoCOA ⟨true, some 40, false, false⟩ =
      .silencioPositivoConNotifTardiaSoloConfirmatoriaArt210 ∧
    evaluarSilencioAdministrativoCOA ⟨false, none, false, true⟩ = .enCursoSinSilencio ∧
    evaluarSilencioAdministrativoCOA ⟨true, none, false, true⟩ = .inejecutableVicioNulidad ∧
    evaluarSilencioAdministrativoCOA ⟨false, some 20, false, false⟩ = .resueltoTempestivamente ∧
    evaluarSilencioAdministrativoCOA ⟨true, none, true, false⟩ = .noAplicaAccesoInfoPublica := by
  decide +kernel

theorem coa_caducidad_ampliacion_remate_y_recargo :
    fechaCaducidadOficioCOA ⟨2025, 1, 31⟩ = some ⟨2025, 3, 31⟩ ∧
    fechaCaducidadOficioCOA ⟨2025, 12, 31⟩ = some ⟨2026, 2, 28⟩ ∧
    ampliacionAdmisibleCOA ⟨10, 5, true, false, false, false⟩ = true ∧
    ampliacionAdmisibleCOA ⟨10, 5, true, false, true, false⟩ = false ∧
    depositoRemateCoactivoCOARacional 100000 false true false = some (0, 100) ∧
    depositoRemateCoactivoCOARacional 100000 false true true = some (1000000, 100) ∧
    depositoRemateCoactivoCOARacional 1 false false false = some (10, 100) ∧
    recargoEjecucionSustitutoriaCOA239Racional 50000 = (1000000, 100) := by
  decide +kernel

end LeyesEc.Ejecutable.A4.Coa
