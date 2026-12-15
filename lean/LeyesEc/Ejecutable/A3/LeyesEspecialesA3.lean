-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Ejecutable.A3.CodigoCivil

namespace LeyesEc.Ejecutable.A3.LeyesEspecialesA3

open LeyesEc.Ejecutable
open LeyesEc.Ejecutable.A3.CodigoCivil

def slugCalidad : String := "ley-del-sistema-ecuatoriano-de-la-calidad"
def slugInquilinato : String := "ley-de-inquilinato"
def slugCOESCCI : String := "codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion"
def slugLODC : String := "ley-organica-de-defensa-del-consumidor"
def slugPH : String := "ley-de-propiedad-horizontal"
def slugComercioElec : String := "ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos"
def slugConcurso : String := "ley-de-concurso-preventivo"

/-! ### 1. Ley del Sistema Ecuatoriano de la Calidad (arts. 53, 53-1, 53-3, 56 y 56-3) — EA06 (fechas civiles) -/

inductive NivelInfraccionCalidad where
  | leve
  | media
  | grave
  | muyGrave
  deriving Repr, DecidableEq, BEq

def multaMaximaSbuCalidad : NivelInfraccionCalidad → Nat
  | .leve => 15
  | .media => 40
  | .grave => 80
  | .muyGrave => 150

/-- Evento sancionatorio con fechas civiles exactas (CC art. 33, incluye años bisiestos, P0-12). -/
structure EventoReincidenciaCalidad where
  fecha1 : FechaCivil
  fecha2 : FechaCivil
  mismaInfraccion : Bool
  mismoReglamentoTecnico : Bool
  deriving Repr, DecidableEq, BEq

def eventoCalidadValido (ev : EventoReincidenciaCalidad) : Bool :=
  fechaCivilValida ev.fecha1 && fechaCivilValida ev.fecha2 && fechaLt ev.fecha1 ev.fecha2

/-- Predicado de reincidencia del art. 56 de la Ley de Calidad (`vigente`):
    mismo año calendario y misma infracción. -/
def esReincidenteCalidadArt56 (ev : EventoReincidenciaCalidad) : Bool :=
  eventoCalidadValido ev && ev.mismaInfraccion && ev.fecha1.anio == ev.fecha2.anio

/-- Predicado de reincidencia del art. 56-3 de la Ley de Calidad (`vigente`):
    año cronológico real desde la primera resolución (`fecha2 <= sumarAniosCivil fecha1 1`),
    misma infracción y mismo Reglamento Técnico. -/
def esReincidenteCalidadArt56i3 (ev : EventoReincidenciaCalidad) : Bool :=
  eventoCalidadValido ev && ev.mismaInfraccion && ev.mismoReglamentoTecnico &&
  fechaLe ev.fecha2 (sumarAniosCivil ev.fecha1 1)

/-! ### 2. Ley de Inquilinato (arts. 17, 19 y 50) — P0-11 y EA07 (fechas civiles exactas, P1-02) -/

/-- Componente aritmético del avalúo catastral del art. 17 Ley de Inquilinato (inmueble íntegro,
    sin impuestos municipales adicionales, P0-11). Para arriendo parcial o con impuestos se abstiene L4. -/
def canonDentroComponenteAvaluoIntegroArt17
    (canonMensualCtv avaluoComercialCtv impuestosMunicipalesCtv : Nat)
    (esArriendoIntegro : Bool) : Option Bool :=
  if !esArriendoIntegro || impuestosMunicipalesCtv > 0 then
    none
  else
    some (120 * canonMensualCtv ≤ avaluoComercialCtv)

/-- Evaluación de prescripción con fechas civiles exactas (CC art. 33) y dies a quo común (P1-02):
    - `art. 19`: prescribe después de cumplidos 2 años civiles (`fechaActual > sumarAniosCivil fechaInicio 2`).
    - `art. 50`: prescribe después de 6 meses civiles si `canonSucres > 2000`, o 2 años si `canonSucres <= 2000`. -/
def prescritoInquilinatoArt19Fecha (fechaInicio fechaActual : FechaCivil) : Option Bool :=
  if !fechaCivilValida fechaInicio || !fechaCivilValida fechaActual || !fechaLe fechaInicio fechaActual then
    none
  else
    some (fechaLt (sumarAniosCivil fechaInicio 2) fechaActual)

def prescritoInquilinatoArt50Fecha (canonMensualSucres : Nat) (fechaInicio fechaActual : FechaCivil) : Option Bool :=
  if !fechaCivilValida fechaInicio || !fechaCivilValida fechaActual || !fechaLe fechaInicio fechaActual then
    none
  else if canonMensualSucres ≤ 2000 then
    some (fechaLt (sumarAniosCivil fechaInicio 2) fechaActual)
  else
    some (fechaLt (sumarMesesCivil fechaInicio 6) fechaActual)

/-! ### 3. COESCCI / Código Ingenios — Tablas parseadas + régimen de personas protegidas (P0-09) -/

structure TramoTablaCtv where
  minCtv : Nat
  maxCtv : Option Nat
  valor : Nat
  deriving Repr, DecidableEq, BEq

def tablaGarantiasCOESCCI : List TramoTablaCtv := [
  ⟨1, some 2000000, 1⟩,
  ⟨2000001, some 5000000, 2⟩,
  ⟨5000001, none, 3⟩
]

def tablaConveniosCOESCCI : List TramoTablaCtv := [
  ⟨1, some 200000, 18⟩,
  ⟨200001, some 500000, 27⟩,
  ⟨500001, some 1000000, 36⟩,
  ⟨1000001, some 2000000, 54⟩,
  ⟨2000001, some 2500000, 72⟩,
  ⟨2500001, some 3000000, 90⟩,
  ⟨3000001, some 3500000, 108⟩,
  ⟨3500001, some 4000000, 126⟩,
  ⟨4000001, some 4500000, 144⟩,
  ⟨4500001, some 5000000, 162⟩,
  ⟨5000001, some 5500000, 180⟩,
  ⟨5500001, none, 240⟩
]

def buscarIndiceTramoCtv : List TramoTablaCtv → Nat → Nat → Option Nat
  | [], _, _ => none
  | t :: ts, montoCtv, idx =>
      match t.maxCtv with
      | none =>
          if montoCtv ≥ t.minCtv then some idx else buscarIndiceTramoCtv ts montoCtv (idx + 1)
      | some hi =>
          if montoCtv ≥ t.minCtv && montoCtv ≤ hi then some idx else buscarIndiceTramoCtv ts montoCtv (idx + 1)

def buscarTramoCtv : List TramoTablaCtv → Nat → Option Nat
  | [], _ => none
  | t :: ts, montoCtv =>
      match t.maxCtv with
      | none =>
          if montoCtv ≥ t.minCtv then some t.valor else buscarTramoCtv ts montoCtv
      | some hi =>
          if montoCtv ≥ t.minCtv && montoCtv ≤ hi then some t.valor else buscarTramoCtv ts montoCtv

/-- Plazo máximo de convenio COESCCI art. 32-4 incorporando los dos párrafos operativos posteriores
    a la tabla (P0-09):
    - Persona ordinaria: aplica la tabla de 12 tramos (18..240 meses).
    - Persona protegida (discapacidad, enfermedad catastrófica/rara/huérfana o sustituto):
      utiliza el siguiente estrato más favorable y hasta 360 meses en el último estrato (`>= $55.000,01`). -/
def plazoConvenioCOESCCIMeses (montoCtv : Nat) (esPersonaProtegida : Bool) : Option Nat :=
  match buscarIndiceTramoCtv tablaConveniosCOESCCI montoCtv 0 with
  | none => none
  | some idx =>
      if !esPersonaProtegida then
        (tablaConveniosCOESCCI[idx]?).map TramoTablaCtv.valor
      else if idx + 1 < tablaConveniosCOESCCI.length then
        (tablaConveniosCOESCCI[idx + 1]?).map TramoTablaCtv.valor
      else
        some 360

/-- Garantía COESCCI art. 32-2 y art. 32-4 (P0-09):
    1 = 1 garantía personal, 2 = 2 garantías personales, 3 = 1 garantía real.
    Para persona protegida, en estratos 1 y 2 aplica el estrato más favorable (1 garantía personal);
    en el último estrato (`>= $50.000,01` / `$55.000,01+`), art. 32-4 inc. final mantiene la misma garantía. -/
def garantiaCOESCCICodigo (montoCtv : Nat) (esPersonaProtegida : Bool) : Option Nat :=
  match buscarIndiceTramoCtv tablaGarantiasCOESCCI montoCtv 0 with
  | none => none
  | some idx =>
      if !esPersonaProtegida then
        (tablaGarantiasCOESCCI[idx]?).map TramoTablaCtv.valor
      else if idx == 0 then
        some 1
      else if idx == 1 then
        some 1
      else
        some 3

inductive DerechoPICOESCCI where
  | obraAudiovisual
  | patente
  | modeloUtilidad
  | disenoIndustrial
  | marcaRenovable
  | obtencionArbolesYVides
  | obtencionOtrasEspecies
  deriving Repr, DecidableEq, BEq

def duracionProteccionAniosCOESCCI : DerechoPICOESCCI → Nat
  | .obraAudiovisual => 70
  | .patente => 20
  | .modeloUtilidad => 10
  | .disenoIndustrial => 10
  | .marcaRenovable => 10
  | .obtencionArbolesYVides => 18
  | .obtencionOtrasEspecies => 15

/-! ### 4. Propiedad Horizontal (art. 7 y 11), LODC (art. 72/80) y Concurso Preventivo (art. 30) — P1-12, P1-13 -/

inductive DecisionPH where
  | obraEstructural       -- art. 7: >= 75 %
  | modificacionFachada (sinAfectacionEstructural : Bool) -- art. 7: >= 60 % si no afecta estructura
  | reglamentoInterno     -- art. 11: >= 2/3
  deriving Repr, DecidableEq, BEq

def mayoriaValidaPH (dec : DecisionPH) (votosFavor totalCoprop : Nat) : Bool :=
  if totalCoprop == 0 || votosFavor > totalCoprop then false
  else match dec with
  | .obraEstructural => votosFavor * 100 ≥ totalCoprop * 75
  | .modificacionFachada sinAfect =>
      if sinAfect then votosFavor * 100 ≥ totalCoprop * 60
      else votosFavor * 100 ≥ totalCoprop * 75
  | .reglamentoInterno => votosFavor * 3 ≥ totalCoprop * 2

/-- Acuerdo concordatario (Ley de Concurso Preventivo art. 30 — P1-13):
    exige aceptación expresa del deudor, votos de créditos admitidos >= 75 % y plazo <= 7 años. -/
def concordatoConcursoValido
    (aceptacionExpresaDeudor : Bool)
    (soloCreditosAdmitidos : Bool)
    (creditosFavorCtv totalCreditosAdmitidosCtv plazoAnios : Nat) : Bool :=
  aceptacionExpresaDeudor &&
  soloCreditosAdmitidos &&
  totalCreditosAdmitidosCtv > 0 &&
  creditosFavorCtv ≤ totalCreditosAdmitidosCtv &&
  creditosFavorCtv * 100 ≥ totalCreditosAdmitidosCtv * 75 &&
  plazoAnios ≤ 7

/-- Multa por publicidad engañosa (LODC art. 72 y reincidencia art. 80 — P1-12):
    ordinaria USD 1.000–4.000; con reincidencia puede elevarse hasta el doble (USD 8.000). -/
def multaPublicidadEnganosaLODCValida (multaCtv : Nat) (esReincidencia : Bool) : Bool :=
  let techo := if esReincidencia then 800000 else 400000
  100000 ≤ multaCtv && multaCtv ≤ techo

/-! ### Teoremas probados en kernel -/

/-- EA06 (fechas civiles exactas): divergencia de criterios entre art. 56 (año calendario) y
    art. 56-3 (año cronológico + mismo RT), incluyendo año bisiesto 2024. -/
theorem calidad_ea06_divergencia_fechas_civiles :
    let evCruceAnio : EventoReincidenciaCalidad := ⟨⟨2025, 11, 1⟩, ⟨2026, 2, 1⟩, true, true⟩
    let evDistintoRT : EventoReincidenciaCalidad := ⟨⟨2026, 2, 1⟩, ⟨2026, 5, 1⟩, true, false⟩
    let evBisiesto : EventoReincidenciaCalidad := ⟨⟨2023, 3, 1⟩, ⟨2024, 3, 1⟩, true, true⟩
    esReincidenteCalidadArt56 evCruceAnio = false ∧
    esReincidenteCalidadArt56i3 evCruceAnio = true ∧
    esReincidenteCalidadArt56 evDistintoRT = true ∧
    esReincidenteCalidadArt56i3 evDistintoRT = false ∧
    esReincidenteCalidadArt56i3 evBisiesto = true := by
  decide

theorem calidad_escala_multas_estrictamente_creciente :
    multaMaximaSbuCalidad .leve < multaMaximaSbuCalidad .media ∧
    multaMaximaSbuCalidad .media < multaMaximaSbuCalidad .grave ∧
    multaMaximaSbuCalidad .grave < multaMaximaSbuCalidad .muyGrave := by
  decide

/-- EA07 (fechas civiles exactas con dies a quo común y frontera de aniversario de 6 meses). -/
theorem inquilinato_ea07_divergencia_y_frontera_aniversario :
    -- Al aniversario exacto de 6 meses (2025-01-15 -> 2025-07-15): vigente bajo ambos
    prescritoInquilinatoArt19Fecha ⟨2025, 1, 15⟩ ⟨2025, 7, 15⟩ = some false ∧
    prescritoInquilinatoArt50Fecha 7500000 ⟨2025, 1, 15⟩ ⟨2025, 7, 15⟩ = some false ∧
    -- Un día después (2025-07-16) y al año (2026-01-15): art. 19 vigente vs. art. 50 prescrito
    prescritoInquilinatoArt19Fecha ⟨2025, 1, 15⟩ ⟨2025, 7, 16⟩ = some false ∧
    prescritoInquilinatoArt50Fecha 7500000 ⟨2025, 1, 15⟩ ⟨2025, 7, 16⟩ = some true ∧
    prescritoInquilinatoArt19Fecha ⟨2025, 1, 15⟩ ⟨2026, 1, 15⟩ = some false ∧
    prescritoInquilinatoArt50Fecha 7500000 ⟨2025, 1, 15⟩ ⟨2026, 1, 15⟩ = some true ∧
    -- Con canon <= 2.000 sucres, coinciden en 2 años
    prescritoInquilinatoArt50Fecha 2000 ⟨2025, 1, 15⟩ ⟨2026, 1, 15⟩ = some false := by
  decide

theorem coescci_tablas_conteo_exacto :
    tablaGarantiasCOESCCI.length = 3 ∧
    tablaConveniosCOESCCI.length = 12 := by
  decide

theorem coescci_protegido_estrato_siguiente_y_360_meses :
    plazoConvenioCOESCCIMeses 100000 false = some 18 ∧
    plazoConvenioCOESCCIMeses 100000 true = some 27 ∧
    plazoConvenioCOESCCIMeses 5500001 false = some 240 ∧
    plazoConvenioCOESCCIMeses 5500001 true = some 360 ∧
    garantiaCOESCCICodigo 3000000 false = some 2 ∧
    garantiaCOESCCICodigo 3000000 true = some 1 ∧
    garantiaCOESCCICodigo 5500001 true = some 3 := by
  decide

theorem coescci_garantias_total_desde_1_ctv (m : Nat) (h : m ≥ 1) :
    (buscarTramoCtv tablaGarantiasCOESCCI m).isSome = true := by
  unfold tablaGarantiasCOESCCI
  by_cases h1 : m ≤ 2000000
  · simp [buscarTramoCtv, h, h1]
  · by_cases h2 : m ≤ 5000000
    · have ha : m ≥ 2000001 := by omega
      simp [buscarTramoCtv, h, h1, h2, ha]
    · have hb : m ≥ 5000001 := by omega
      simp [buscarTramoCtv, h, h1, h2, hb]

theorem coescci_convenios_total_desde_1_ctv (m : Nat) (h : m ≥ 1) :
    (buscarTramoCtv tablaConveniosCOESCCI m).isSome = true := by
  unfold tablaConveniosCOESCCI
  by_cases h1 : m ≤ 200000
  · simp [buscarTramoCtv, h, h1]
  · by_cases h2 : m ≤ 500000
    · have : m ≥ 200001 := by omega
      simp [buscarTramoCtv, h, h1, h2, this]
    · by_cases h3 : m ≤ 1000000
      · have : m ≥ 500001 := by omega
        simp [buscarTramoCtv, h, h1, h2, h3, this]
      · by_cases h4 : m ≤ 2000000
        · have : m ≥ 1000001 := by omega
          simp [buscarTramoCtv, h, h1, h2, h3, h4, this]
        · by_cases h5 : m ≤ 2500000
          · have : m ≥ 2000001 := by omega
            simp [buscarTramoCtv, h, h1, h2, h3, h4, h5, this]
          · by_cases h6 : m ≤ 3000000
            · have : m ≥ 2500001 := by omega
              simp [buscarTramoCtv, h, h1, h2, h3, h4, h5, h6, this]
            · by_cases h7 : m ≤ 3500000
              · have : m ≥ 3000001 := by omega
                simp [buscarTramoCtv, h, h1, h2, h3, h4, h5, h6, h7, this]
              · by_cases h8 : m ≤ 4000000
                · have : m ≥ 3500001 := by omega
                  simp [buscarTramoCtv, h, h1, h2, h3, h4, h5, h6, h7, h8, this]
                · by_cases h9 : m ≤ 4500000
                  · have : m ≥ 4000001 := by omega
                    simp [buscarTramoCtv, h, h1, h2, h3, h4, h5, h6, h7, h8, h9, this]
                  · by_cases h10 : m ≤ 5000000
                    · have : m ≥ 4500001 := by omega
                      simp [buscarTramoCtv, h, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, this]
                    · by_cases h11 : m ≤ 5500000
                      · have : m ≥ 5000001 := by omega
                        simp [buscarTramoCtv, h, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, this]
                      · have : m ≥ 5500001 := by omega
                        simp [buscarTramoCtv, h, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, this]

theorem ph_y_concurso_precondiciones_exactas :
    mayoriaValidaPH .obraEstructural 75 100 = true ∧
    mayoriaValidaPH (.modificacionFachada true) 60 100 = true ∧
    mayoriaValidaPH (.modificacionFachada false) 60 100 = false ∧
    mayoriaValidaPH .reglamentoInterno 2 3 = true ∧
    concordatoConcursoValido true true 75000 100000 7 = true ∧
    concordatoConcursoValido false true 75000 100000 7 = false ∧
    concordatoConcursoValido true true 75000 100000 8 = false := by
  decide

end LeyesEc.Ejecutable.A3.LeyesEspecialesA3
