-- Generado por scripts/generar_motor_hibrido_f5.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Ejecutable.Motor

set_option maxRecDepth 200000
set_option maxHeartbeats 0

/-!
# LeyesEc.Fase5.MotorHibrido.HibridoBase — Motor Híbrido Tipado en Lean 4 (Fase 5B)

Define el núcleo formal tipado para evaluación cuantitativa condicionada de reglas jurídicas
contextuales con:
- Aritmética racional exacta (`CotaRacionalHibrida`, sin truncamientos).
- Premisas habilitantes y excepciones acotadas **indexadas por clave explícita**
  (`premisas : List (String × Bool)`, `excepciones : List (String × Bool)`), sin descartar
  las claves de identificación.
- Validación estricta de intervalos (`bandaValida`) acompañada de un **teorema constructivo
  universal de existencia de testigo racional** (`f5b_sound_bandaValida_existe_testigo`),
  garantizando en el kernel que ninguna banda válida es lógicamente vacía (incluyendo rechazo
  de igualdades incompatibles `= a` y `= b` con `a ≠ b`).
- **Certificado explícito de transformación semántica** (`TransformacionPermitida` +
  `transformacionCompatible`) verificado en kernel directamente contra las `ReglaEjecutable`
  congeladas de `LeyesEc.Ejecutable.A1..A6`.

Todos los teoremas de seguridad (soundness) se prueban universalmente en el kernel de Lean 4
sin pruebas incompletas ni axiomas adicionales.
-/

namespace LeyesEc.Fase5.MotorHibrido

open LeyesEc.Ejecutable

/-- Operador de comparación exacto para cotas racionales del Motor Híbrido. -/
inductive OperadorHibrido where
  | lt
  | le
  | eq
  | ge
  | gt
  deriving Repr, DecidableEq, BEq

/-- Cota numérica racional exacta `num / den` (`den > 0`), sin pérdida por truncamiento. -/
structure CotaRacionalHibrida where
  op : OperadorHibrido
  num : Int
  den : Nat
  deriving Repr, DecidableEq, BEq

/-- Unidades canónicas tipadas del Motor Híbrido (`.otraNoCanonica` fuerza abstención). -/
inductive UnidadTipada where
  | diasCalendario
  | diasHabiles
  | semanas
  | meses
  | anios
  | aniosEdad
  | horas
  | puntosBase
  | porMil
  | centavosUsd
  | sbu
  | fraccionBasica
  | kilometros
  | otraNoCanonica
  deriving Repr, DecidableEq, BEq

/-- Categoría normativa tipada de cada regla desbloqueada. -/
inductive CategoriaReglaHibrida where
  | plazo
  | tasaPorcentaje
  | mayoriaQuorum
  | umbralEdad
  | umbralCuantitativo
  | bandaSancionatoria
  deriving Repr, DecidableEq, BEq

/-- Polaridad jurídica verificada de la regla. -/
inductive PolaridadRegla where
  | cumplimientoCota
  | prohibicionExceso
  | activacionSupuesto
  deriving Repr, DecidableEq, BEq

/-- Condición habilitante explícita indexada por clave. -/
inductive CondicionHibrida where
  | incondicional
  | requierePremisa (clavePremisa : String)
  deriving Repr, DecidableEq, BEq

/-- Excepción legal explícita acotada indexada por clave. -/
inductive TipoExcepcion where
  | sinExcepcion
  | excepcionAcotada (claveExcepcion : String)
  deriving Repr, DecidableEq, BEq

/-- Taxonomía cerrada de las 9 causas auditables de abstención obligatoria L4. -/
inductive CausaAbstencionL4 where
  | remisionReglamentoONormaTecnica
  | conceptoJuridicoIndeterminado
  | facultadDiscrecionalPura
  | negacionOExcepcionCompleja
  | unidadNoCanonicaOMonedaObsoleta
  | ventanaRetrospectivaOInhabilidad
  | alcanceCuantitativoAmbiguo
  | discrepanciaTextoCifraODeonticaAbierta
  | clausulaTransitoriaOHistoricaFija
  deriving Repr, DecidableEq, BEq

/-- Certificado explícito de transformación semántica desde `ReglaEjecutable` (A1–A6) hacia `ReglaHibrida`. -/
inductive TransformacionPermitida where
  | conservaCotasYUnidad
  | desambiguaExactoVerificado
  | reconstruyeIntervaloCompuesto
  | retipaUnidadVerificada
  | abstieneL4
  deriving Repr, DecidableEq, BEq

/-- Estado compilado de una regla contextual en el Motor Híbrido. -/
inductive EstadoReglaHibrida where
  | desbloqueada
      (cat : CategoriaReglaHibrida)
      (pol : PolaridadRegla)
      (unidad : UnidadTipada)
      (cotaMin : Option CotaRacionalHibrida)
      (cotaMax : Option CotaRacionalHibrida)
      (cond : CondicionHibrida)
      (excep : TipoExcepcion)
  | irreductibleL4 (causa : CausaAbstencionL4)
  deriving Repr, DecidableEq, BEq

/-- Regla contextual compilada con trazabilidad a `(id, articuloId)` y certificado de transformación. -/
structure ReglaHibrida where
  id : String
  articuloId : String
  certificado : TransformacionPermitida
  estado : EstadoReglaHibrida
  deriving Repr, DecidableEq, BEq

/-- Hechos estructurados de entrada con mapas explícitos por clave para premisas y excepciones. -/
structure EstadoHechosHibridos where
  valorNum : Option Int := none
  valorDen : Nat := 1
  unidadValor : UnidadTipada := .otraNoCanonica
  premisas : List (String × Bool) := []
  excepciones : List (String × Bool) := []
  deriving Repr, DecidableEq, BEq

/-- Veredicto formal del Motor Híbrido. -/
inductive ResultadoHibrido where
  | cumple (idRegla : String)
  | incumple (idRegla : String)
  | noAplica (idRegla : String)
  | indeterminadoL4 (idRegla : String) (motivo : String)
  deriving Repr, DecidableEq, BEq

/-- Resumen por norma de conservación y salto de cobertura (reglas y artículos ejecutables). -/
structure ResumenNormaHibrida where
  slug : String
  totalReglas : Nat
  directasPrevias : Nat
  desbloqueadasHibridas : Nat
  irreductiblesL4 : Nat
  articulosEjecutables : Nat
  articulosDirectosPrevios : Nat
  articulosGanadosHibridos : Nat
  articulosSoloL4 : Nat
  deriving Repr, DecidableEq, BEq

/-- Resumen agregado de un área o del corpus completo 420/420. -/
structure ResumenAreaHibrida where
  totalNormas : Nat
  totalReglas : Nat
  directasPrevias : Nat
  desbloqueadasHibridas : Nat
  irreductiblesL4 : Nat
  articulosEjecutables : Nat
  articulosDirectosPrevios : Nat
  articulosGanadosHibridos : Nat
  articulosSoloL4 : Nat
  deriving Repr, DecidableEq, BEq

/-- Búsqueda exacta de un hecho booleano por su clave jurídica explícita. -/
def buscarBoolClave : List (String × Bool) → String → Option Bool
  | [], _ => none
  | (k, v) :: rest, clave => if k == clave then some v else buscarBoolClave rest clave

/-- Etiqueta textual canónica de una causa de abstención L4. -/
def etiquetaCausaL4 : CausaAbstencionL4 → String
  | .remisionReglamentoONormaTecnica => "remisionReglamentoONormaTecnica"
  | .conceptoJuridicoIndeterminado => "conceptoJuridicoIndeterminado"
  | .facultadDiscrecionalPura => "facultadDiscrecionalPura"
  | .negacionOExcepcionCompleja => "negacionOExcepcionCompleja"
  | .unidadNoCanonicaOMonedaObsoleta => "unidadNoCanonicaOMonedaObsoleta"
  | .ventanaRetrospectivaOInhabilidad => "ventanaRetrospectivaOInhabilidad"
  | .alcanceCuantitativoAmbiguo => "alcanceCuantitativoAmbiguo"
  | .discrepanciaTextoCifraODeonticaAbierta => "discrepanciaTextoCifraODeonticaAbierta"
  | .clausulaTransitoriaOHistoricaFija => "clausulaTransitoriaOHistoricaFija"

/-- Comparación exacta entre fracción `xNum / xDen` y cota racional `c.num / c.den` (`den > 0`). -/
def cumpleCotaHibridaQ (xNum : Int) (xDen : Nat) (c : CotaRacionalHibrida) : Bool :=
  if xDen == 0 || c.den == 0 then
    false
  else
    let lhs : Int := xNum * Int.ofNat c.den
    let rhs : Int := c.num * Int.ofNat xDen
    match c.op with
    | .lt => lhs < rhs
    | .le => lhs ≤ rhs
    | .eq => lhs == rhs
    | .ge => lhs ≥ rhs
    | .gt => lhs > rhs

/-- Verifica simultáneamente cota inferior y cota superior opcionales. -/
def cumpleCotasHibridasQ (xNum : Int) (xDen : Nat) (cmin cmax : Option CotaRacionalHibrida) : Bool :=
  let okMin := match cmin with | none => true | some c => cumpleCotaHibridaQ xNum xDen c
  let okMax := match cmax with | none => true | some c => cumpleCotaHibridaQ xNum xDen c
  okMin && okMax

/-- Invariante estricta de banda no vacía (P1-08):
    - Impide cotas ausentes y denominadores cero.
    - Restringe operadores válidos por extremo (`ge`/`gt`/`eq` en inferior, `le`/`lt`/`eq` en superior).
    - En igualdades duales `(eq, eq)` exige igualdad racional exacta (`lhs == rhs`), rechazando `(= 1, = 2)`.
    - En intervalos `[lo, hi]` exige `lo ≤ hi` (o `lo < hi` si alguno es estricto `gt`/`lt`). -/
def bandaValida (cmin cmax : Option CotaRacionalHibrida) : Bool :=
  match cmin, cmax with
  | none, none => false
  | some c, none =>
      c.den > 0 &&
      match c.op with
      | .ge | .gt | .eq => true
      | .lt | .le => false
  | none, some c =>
      c.den > 0 &&
      match c.op with
      | .le | .lt | .eq => true
      | .ge | .gt => false
  | some lo, some hi =>
      lo.den > 0 && hi.den > 0 &&
      let lhs : Int := lo.num * Int.ofNat hi.den
      let rhs : Int := hi.num * Int.ofNat lo.den
      match lo.op, hi.op with
      | .eq, .eq => lhs == rhs
      | .ge, .le => decide (lhs ≤ rhs)
      | .ge, .lt => decide (lhs < rhs)
      | .gt, .le => decide (lhs < rhs)
      | .gt, .lt => decide (lhs < rhs)
      | _, _ => false

/-- Verifica que una regla híbrida desbloqueada cumpla todas las invariantes de seguridad estructural. -/
def reglaDesbloqueadaValida (r : ReglaHibrida) : Bool :=
  match r.estado with
  | .irreductibleL4 _ => true
  | .desbloqueada _ _ u cmin cmax _ _ =>
      (u != .otraNoCanonica) && bandaValida cmin cmax

/-- Verifica que todas las reglas de una lista satisfagan `reglaDesbloqueadaValida`. -/
def todasDesbloqueadasValidas (rs : List ReglaHibrida) : Bool :=
  rs.all reglaDesbloqueadaValida

/-- Convierte `OperadorCota` (A1–A6) a `OperadorHibrido` para verificación de certificado. -/
def opEjecAHib : OperadorCota → OperadorHibrido
  | .lt => .lt
  | .le => .le
  | .eq => .eq
  | .ge => .ge
  | .gt => .gt

/-- Compara una `Option CotaRacional` congelada de A1–A6 contra una `Option CotaRacionalHibrida`. -/
def cotaCoincideExacta : Option CotaRacional → Option CotaRacionalHibrida → Bool
  | none, none => true
  | some c1, some c2 =>
      (opEjecAHib c1.op == c2.op) && (c1.num == c2.num) && (c1.den == c2.den)
  | _, _ => false

/-- Compatibilidad de unidad congelada `UnidadMedida` (A1–A6) con `UnidadTipada` (5B). -/
def unidadCoincideDirecta : UnidadMedida → UnidadTipada → Bool
  | .centavosUsd, .centavosUsd => true
  | .puntosBase, .puntosBase => true
  | .porMil, .porMil => true
  | .dias, .diasCalendario => true
  | .diasHabiles, .diasHabiles => true
  | .meses, .meses => true
  | .anios, .anios => true
  | .anios, .aniosEdad => true
  | .horas, .horas => true
  | .sbu, .sbu => true
  | .fraccionBasica, .fraccionBasica => true
  | .otra, .semanas => true
  | .otra, .kilometros => true
  | _, _ => false

/-- Verifica en kernel (P1-07) que la transformación desde la regla congelada `r : ReglaEjecutable`
    hacia `h : ReglaHibrida` respeta el certificado declarado (`TransformacionPermitida`):
    impide alteraciones silenciosas de operadores, magnitudes racionales o unidades. -/
def transformacionCompatible (r : ReglaEjecutable) (h : ReglaHibrida) : Bool :=
  (r.id == h.id) && (r.articuloId == h.articuloId) &&
  match h.certificado, h.estado with
  | .abstieneL4, .irreductibleL4 _ => true
  | .conservaCotasYUnidad, .desbloqueada _ _ u cmin cmax _ _ =>
      unidadCoincideDirecta r.unidad u &&
      cotaCoincideExacta r.cotaMin cmin &&
      cotaCoincideExacta r.cotaMax cmax
  | .desambiguaExactoVerificado, .desbloqueada _ _ u cmin cmax _ _ =>
      match r.cotaMin, r.cotaMax with
      | some c1, some c2 =>
          (c1.op == .eq) && (c2.op == .eq) && (c1.num == c2.num) && (c1.den == c2.den) &&
          (unidadCoincideDirecta r.unidad u || (r.unidad == .dias && u == .diasHabiles)) &&
          match cmin, cmax with
          | none, some hi => (hi.op == .le) && (hi.num == c1.num) && (hi.den == c1.den)
          | some lo, none => (lo.op == .ge) && (lo.num == c1.num) && (lo.den == c1.den)
          | _, _ => false
      | _, _ => false
  | .reconstruyeIntervaloCompuesto, .desbloqueada _ _ u (some lo) (some hi) _ _ =>
      unidadCoincideDirecta r.unidad u &&
      bandaValida (some lo) (some hi) &&
      (match r.cotaMax with
       | some cx => (cx.num == hi.num) && (cx.den == hi.den)
       | none =>
           match r.cotaMin with
           | some cm => (cm.num == lo.num) && (cm.den == lo.den)
           | none => false)
  | .retipaUnidadVerificada, .desbloqueada _ _ u cmin cmax _ _ =>
      ((r.unidad == .anios && (u == .anios || u == .aniosEdad)) ||
       (r.unidad == .dias && u == .diasHabiles)) &&
      cotaCoincideExacta r.cotaMin cmin &&
      cotaCoincideExacta r.cotaMax cmax
  | _, _ => false

/-- Auxiliar cuantitativo del evaluador híbrido (una vez superadas unidad canónica, premisa y excepción). -/
def evaluarCotasHibridas (id : String) (pol : PolaridadRegla) (u : UnidadTipada)
    (cmin cmax : Option CotaRacionalHibrida) (h : EstadoHechosHibridos) : ResultadoHibrido :=
  if h.unidadValor != u then
    .noAplica id
  else
    match h.valorNum with
    | none => .indeterminadoL4 id "falta_valor_cuantitativo"
    | some v =>
        if h.valorDen == 0 then
          .indeterminadoL4 id "denominador_cero"
        else
          let dentro := cumpleCotasHibridasQ v h.valorDen cmin cmax
          match pol with
          | .activacionSupuesto => if dentro then .cumple id else .noAplica id
          | .cumplimientoCota => if dentro then .cumple id else .incumple id
          | .prohibicionExceso => if dentro then .cumple id else .incumple id

/-- Auxiliar de excepción legal acotada indexada por clave exacta `ke`. -/
def evaluarConExcepcion (id : String) (pol : PolaridadRegla) (u : UnidadTipada)
    (cmin cmax : Option CotaRacionalHibrida) (excep : TipoExcepcion)
    (h : EstadoHechosHibridos) : ResultadoHibrido :=
  match excep with
  | .sinExcepcion => evaluarCotasHibridas id pol u cmin cmax h
  | .excepcionAcotada ke =>
      match buscarBoolClave h.excepciones ke with
      | some true => .noAplica id
      | none => .indeterminadoL4 id "falta_verificacion_excepcion"
      | some false => evaluarCotasHibridas id pol u cmin cmax h

/-- Evaluador formal seguro del Motor Híbrido Tipado (premisa y excepción verificadas por clave exacta). -/
def evaluarReglaHibrida (r : ReglaHibrida) (h : EstadoHechosHibridos) : ResultadoHibrido :=
  match r.estado with
  | .irreductibleL4 causa =>
      .indeterminadoL4 r.id (etiquetaCausaL4 causa)
  | .desbloqueada _ pol u cmin cmax cond excep =>
      if u == .otraNoCanonica then
        .indeterminadoL4 r.id "unidad_no_canonica"
      else
        match cond with
        | .incondicional => evaluarConExcepcion r.id pol u cmin cmax excep h
        | .requierePremisa kp =>
            match buscarBoolClave h.premisas kp with
            | none => .indeterminadoL4 r.id "falta_premisa_habilitante"
            | some false => .noAplica r.id
            | some true => evaluarConExcepcion r.id pol u cmin cmax excep h

/-- Predicado auxiliar: indica si un veredicto es decisorio (`.cumple` o `.incumple`). -/
def esVeredictoDecisorio : ResultadoHibrido → Bool
  | .cumple _ => true
  | .incumple _ => true
  | .noAplica _ => false
  | .indeterminadoL4 _ _ => false

/-- Predicado auxiliar: indica si una regla contextual quedó desbloqueada. -/
def esDesbloqueada (r : ReglaHibrida) : Bool :=
  match r.estado with
  | .desbloqueada _ _ _ _ _ _ _ => true
  | .irreductibleL4 _ => false

/-- Predicado auxiliar: cuenta reglas abstenidas por una causa L4 específica. -/
def contarCausaL4 (rs : List ReglaHibrida) (causa : CausaAbstencionL4) : Nat :=
  rs.foldl (fun acc r =>
    match r.estado with
    | .irreductibleL4 c => if c == causa then acc + 1 else acc
    | .desbloqueada _ _ _ _ _ _ _ => acc) 0

/-- Cuenta `(desbloqueadas, irreductiblesL4)` en un solo recorrido lineal. -/
def contarEstadosHibridos (rs : List ReglaHibrida) : Nat × Nat :=
  rs.foldl (fun (d, l) r => if esDesbloqueada r then (d + 1, l) else (d, l + 1)) (0, 0)

/-- Suma de resúmenes de normas de un área. -/
def agregarResumenNormas (ns : List ResumenNormaHibrida) : ResumenAreaHibrida :=
  ns.foldl
    (fun acc n =>
      { totalNormas := acc.totalNormas + 1
        totalReglas := acc.totalReglas + n.totalReglas
        directasPrevias := acc.directasPrevias + n.directasPrevias
        desbloqueadasHibridas := acc.desbloqueadasHibridas + n.desbloqueadasHibridas
        irreductiblesL4 := acc.irreductiblesL4 + n.irreductiblesL4
        articulosEjecutables := acc.articulosEjecutables + n.articulosEjecutables
        articulosDirectosPrevios := acc.articulosDirectosPrevios + n.articulosDirectosPrevios
        articulosGanadosHibridos := acc.articulosGanadosHibridos + n.articulosGanadosHibridos
        articulosSoloL4 := acc.articulosSoloL4 + n.articulosSoloL4 })
    { totalNormas := 0, totalReglas := 0, directasPrevias := 0, desbloqueadasHibridas := 0,
      irreductiblesL4 := 0, articulosEjecutables := 0, articulosDirectosPrevios := 0,
      articulosGanadosHibridos := 0, articulosSoloL4 := 0 }

/-- Suma de resúmenes de áreas. -/
def sumarResumenesAreas (as : List ResumenAreaHibrida) : ResumenAreaHibrida :=
  as.foldl
    (fun acc a =>
      { totalNormas := acc.totalNormas + a.totalNormas
        totalReglas := acc.totalReglas + a.totalReglas
        directasPrevias := acc.directasPrevias + a.directasPrevias
        desbloqueadasHibridas := acc.desbloqueadasHibridas + a.desbloqueadasHibridas
        irreductiblesL4 := acc.irreductiblesL4 + a.irreductiblesL4
        articulosEjecutables := acc.articulosEjecutables + a.articulosEjecutables
        articulosDirectosPrevios := acc.articulosDirectosPrevios + a.articulosDirectosPrevios
        articulosGanadosHibridos := acc.articulosGanadosHibridos + a.articulosGanadosHibridos
        articulosSoloL4 := acc.articulosSoloL4 + a.articulosSoloL4 })
    { totalNormas := 0, totalReglas := 0, directasPrevias := 0, desbloqueadasHibridas := 0,
      irreductiblesL4 := 0, articulosEjecutables := 0, articulosDirectosPrevios := 0,
      articulosGanadosHibridos := 0, articulosSoloL4 := 0 }

/-- Empareja en tiempo lineal `O(N)` las reglas contextuales de un `ModeloNorma` congelado
    verificando `transformacionCompatible r h` (identidad + certificado de cotas y unidad). -/
def emparejarContextualesReglas : List ReglaEjecutable → List ReglaHibrida → Option (List ReglaHibrida)
  | [], hs => some hs
  | r :: rs, hs =>
      if r.evaluacionDirecta then
        emparejarContextualesReglas rs hs
      else
        match hs with
        | [] => none
        | h :: hs' =>
            if transformacionCompatible r h then
              emparejarContextualesReglas rs hs'
            else
              none

def correspondenciaContextualesAreaGo : List ModeloNorma → List ReglaHibrida → Bool
  | [], [] => true
  | [], _ :: _ => false
  | m :: ms, hs =>
      match emparejarContextualesReglas m.reglas hs with
      | none => false
      | some rest => correspondenciaContextualesAreaGo ms rest

def correspondenciaContextualesArea (ms : List ModeloNorma) (hs : List ReglaHibrida) : Bool :=
  correspondenciaContextualesAreaGo ms hs

/-- Deriva directamente en kernel, a partir de `(modelosArea, reglasHibridasArea)`, la
    cobertura exacta de artículos ejecutables verificando simultáneamente `transformacionCompatible`. -/
def clasificarArticulosNormaGo
    (artActual : Option String) (hasDir hasDesb : Bool) (cDir cGan cL4 : Nat) :
    List ReglaEjecutable → List ReglaHibrida → Option (Nat × Nat × Nat × List ReglaHibrida)
  | [], hs =>
      match artActual with
      | none => some (cDir, cGan, cL4, hs)
      | some _ =>
          let (d', g', l') :=
            if hasDir then (cDir + 1, cGan, cL4)
            else if hasDesb then (cDir, cGan + 1, cL4)
            else (cDir, cGan, cL4 + 1)
          some (d', g', l', hs)
  | r :: rs, hs =>
      let (d0, g0, l0, hd0, hb0) :=
        match artActual with
        | none => (cDir, cGan, cL4, false, false)
        | some prev =>
            if prev == r.articuloId then
              (cDir, cGan, cL4, hasDir, hasDesb)
            else
              let (d1, g1, l1) :=
                if hasDir then (cDir + 1, cGan, cL4)
                else if hasDesb then (cDir, cGan + 1, cL4)
                else (cDir, cGan, cL4 + 1)
              (d1, g1, l1, false, false)
      if r.evaluacionDirecta then
        clasificarArticulosNormaGo (some r.articuloId) true hb0 d0 g0 l0 rs hs
      else
        match hs with
        | [] => none
        | h :: hs' =>
            if transformacionCompatible r h then
              clasificarArticulosNormaGo (some r.articuloId) hd0 (hb0 || esDesbloqueada h) d0 g0 l0 rs hs'
            else
              none

def coberturaArticulosAreaGo (d g l : Nat) : List ModeloNorma → List ReglaHibrida → Option (Nat × Nat × Nat)
  | [], [] => some (d, g, l)
  | [], _ :: _ => none
  | m :: ms, hs =>
      match clasificarArticulosNormaGo none false false d g l m.reglas hs with
      | none => none
      | some (d', g', l', rest) => coberturaArticulosAreaGo d' g' l' ms rest

def coberturaArticulosArea (ms : List ModeloNorma) (hs : List ReglaHibrida) : Option (Nat × Nat × Nat) :=
  coberturaArticulosAreaGo 0 0 0 ms hs

/-! ### Teoremas Universales de Seguridad (Soundness) en el Kernel de Lean 4 -/

/-- Toda regla irreductible L4 siempre devuelve `.indeterminadoL4` bajo cualquier hecho. -/
theorem f5b_sound_irreductibleL4_siempre_indeterminado
    (id art : String) (cert : TransformacionPermitida) (causa : CausaAbstencionL4)
    (h : EstadoHechosHibridos) :
    evaluarReglaHibrida ⟨id, art, cert, .irreductibleL4 causa⟩ h =
      .indeterminadoL4 id (etiquetaCausaL4 causa) := by
  rfl

/-- Toda regla con unidad `.otraNoCanonica` siempre devuelve `.indeterminadoL4`. -/
theorem f5b_sound_unidad_otra_siempre_indeterminado
    (id art : String) (cert : TransformacionPermitida) (cat : CategoriaReglaHibrida)
    (pol : PolaridadRegla) (cmin cmax : Option CotaRacionalHibrida)
    (cond : CondicionHibrida) (excep : TipoExcepcion) (h : EstadoHechosHibridos) :
    evaluarReglaHibrida ⟨id, art, cert, .desbloqueada cat pol .otraNoCanonica cmin cmax cond excep⟩ h =
      .indeterminadoL4 id "unidad_no_canonica" := by
  rfl

/-- Si una regla exige la premisa de clave `kp` y `buscarBoolClave h.premisas kp = none`, nunca concluye. -/
theorem f5b_sound_premisa_none_abstiene
    (id art kp : String) (cert : TransformacionPermitida) (cat : CategoriaReglaHibrida)
    (pol : PolaridadRegla) (u : UnidadTipada) (cmin cmax : Option CotaRacionalHibrida)
    (excep : TipoExcepcion) (h : EstadoHechosHibridos)
    (hPrem : buscarBoolClave h.premisas kp = none) :
    esVeredictoDecisorio
      (evaluarReglaHibrida ⟨id, art, cert, .desbloqueada cat pol u cmin cmax (.requierePremisa kp) excep⟩ h) = false := by
  unfold evaluarReglaHibrida
  cases hU : (u == .otraNoCanonica) <;> simp [hU, hPrem, esVeredictoDecisorio]

/-- Si una regla exige la premisa de clave `kp` y `buscarBoolClave h.premisas kp = some false`, devuelve `.noAplica`. -/
theorem f5b_sound_premisa_false_noAplica
    (id art kp : String) (cert : TransformacionPermitida) (cat : CategoriaReglaHibrida)
    (pol : PolaridadRegla) (u : UnidadTipada) (cmin cmax : Option CotaRacionalHibrida)
    (excep : TipoExcepcion) (h : EstadoHechosHibridos)
    (hU : (u == .otraNoCanonica) = false) (hPrem : buscarBoolClave h.premisas kp = some false) :
    evaluarReglaHibrida ⟨id, art, cert, .desbloqueada cat pol u cmin cmax (.requierePremisa kp) excep⟩ h =
      .noAplica id := by
  unfold evaluarReglaHibrida
  simp [hU, hPrem]

/-- Si la excepción de clave `ke` está activa (`some true`), la regla nunca sanciona ni emite veredicto decisorio. -/
theorem f5b_sound_excepcion_activa_nunca_sanciona
    (id art ke : String) (cert : TransformacionPermitida) (cat : CategoriaReglaHibrida)
    (pol : PolaridadRegla) (u : UnidadTipada) (cmin cmax : Option CotaRacionalHibrida)
    (cond : CondicionHibrida) (h : EstadoHechosHibridos)
    (hExc : buscarBoolClave h.excepciones ke = some true) :
    esVeredictoDecisorio
      (evaluarReglaHibrida ⟨id, art, cert, .desbloqueada cat pol u cmin cmax cond (.excepcionAcotada ke)⟩ h) = false := by
  unfold evaluarReglaHibrida evaluarConExcepcion
  cases hU : (u == .otraNoCanonica)
  · cases cond with
    | incondicional => simp [hU, hExc, esVeredictoDecisorio]
    | requierePremisa kp =>
        cases hP : buscarBoolClave h.premisas kp with
        | none => simp [hU, hP, esVeredictoDecisorio]
        | some b => cases b <;> simp [hU, hP, hExc, esVeredictoDecisorio]
  · simp [hU, esVeredictoDecisorio]

/-- Si la excepción de clave `ke` no se ha verificado (`none`), la regla nunca emite veredicto decisorio. -/
theorem f5b_sound_excepcion_desconocida_nunca_concluye
    (id art ke : String) (cert : TransformacionPermitida) (cat : CategoriaReglaHibrida)
    (pol : PolaridadRegla) (u : UnidadTipada) (cmin cmax : Option CotaRacionalHibrida)
    (cond : CondicionHibrida) (h : EstadoHechosHibridos)
    (hExc : buscarBoolClave h.excepciones ke = none) :
    esVeredictoDecisorio
      (evaluarReglaHibrida ⟨id, art, cert, .desbloqueada cat pol u cmin cmax cond (.excepcionAcotada ke)⟩ h) = false := by
  unfold evaluarReglaHibrida evaluarConExcepcion
  cases hU : (u == .otraNoCanonica)
  · cases cond with
    | incondicional => simp [hU, hExc, esVeredictoDecisorio]
    | requierePremisa kp =>
        cases hP : buscarBoolClave h.premisas kp with
        | none => simp [hU, hP, esVeredictoDecisorio]
        | some b => cases b <;> simp [hU, hP, hExc, esVeredictoDecisorio]
  · simp [hU, esVeredictoDecisorio]

/-- Si la unidad del hecho es incompatible con la unidad de la regla, nunca emite `.cumple` ni `.incumple`. -/
theorem f5b_sound_unidad_incompatible_nunca_concluye
    (id art : String) (cert : TransformacionPermitida) (cat : CategoriaReglaHibrida)
    (pol : PolaridadRegla) (u : UnidadTipada) (cmin cmax : Option CotaRacionalHibrida)
    (cond : CondicionHibrida) (excep : TipoExcepcion) (h : EstadoHechosHibridos)
    (hIncomp : (h.unidadValor != u) = true) :
    esVeredictoDecisorio
      (evaluarReglaHibrida ⟨id, art, cert, .desbloqueada cat pol u cmin cmax cond excep⟩ h) = false := by
  have hAux : esVeredictoDecisorio (evaluarConExcepcion id pol u cmin cmax excep h) = false := by
    unfold evaluarConExcepcion evaluarCotasHibridas
    cases excep with
    | sinExcepcion => simp [hIncomp, esVeredictoDecisorio]
    | excepcionAcotada ke =>
        cases hE : buscarBoolClave h.excepciones ke with
        | none => simp [hE, esVeredictoDecisorio]
        | some b => cases b <;> simp [hE, hIncomp, esVeredictoDecisorio]
  unfold evaluarReglaHibrida
  cases hU : (u == .otraNoCanonica)
  · cases cond with
    | incondicional => simp [hU, hAux]
    | requierePremisa kp =>
        cases hP : buscarBoolClave h.premisas kp with
        | none => simp [hU, hP, esVeredictoDecisorio]
        | some b =>
            cases b with
            | false => simp [hU, hP, esVeredictoDecisorio]
            | true => simp [hU, hP, hAux]
  · simp [hU, esVeredictoDecisorio]

/-- Si falta el valor cuantitativo (`valorNum = none`), nunca emite `.cumple` ni `.incumple`. -/
theorem f5b_sound_valor_none_nunca_concluye
    (id art : String) (cert : TransformacionPermitida) (cat : CategoriaReglaHibrida)
    (pol : PolaridadRegla) (u : UnidadTipada) (cmin cmax : Option CotaRacionalHibrida)
    (cond : CondicionHibrida) (excep : TipoExcepcion) (h : EstadoHechosHibridos)
    (hVal : h.valorNum = none) :
    esVeredictoDecisorio
      (evaluarReglaHibrida ⟨id, art, cert, .desbloqueada cat pol u cmin cmax cond excep⟩ h) = false := by
  have hCotas : esVeredictoDecisorio (evaluarCotasHibridas id pol u cmin cmax h) = false := by
    unfold evaluarCotasHibridas
    cases (h.unidadValor != u) <;> simp [hVal, esVeredictoDecisorio]
  have hAux : esVeredictoDecisorio (evaluarConExcepcion id pol u cmin cmax excep h) = false := by
    unfold evaluarConExcepcion
    cases excep with
    | sinExcepcion => exact hCotas
    | excepcionAcotada ke =>
        cases hE : buscarBoolClave h.excepciones ke with
        | none => simp [hE, esVeredictoDecisorio]
        | some b =>
            cases b with
            | false => simp [hE, hCotas]
            | true => simp [hE, esVeredictoDecisorio]
  unfold evaluarReglaHibrida
  cases hU : (u == .otraNoCanonica)
  · cases cond with
    | incondicional => simp [hU, hAux]
    | requierePremisa kp =>
        cases hP : buscarBoolClave h.premisas kp with
        | none => simp [hU, hP, esVeredictoDecisorio]
        | some b =>
            cases b with
            | false => simp [hU, hP, esVeredictoDecisorio]
            | true => simp [hU, hP, hAux]
  · simp [hU, esVeredictoDecisorio]

/-- Toda regla de polaridad `.activacionSupuesto` nunca devuelve `.incumple`. -/
theorem f5b_sound_activacion_nunca_incumple
    (id art : String) (cert : TransformacionPermitida) (cat : CategoriaReglaHibrida)
    (u : UnidadTipada) (cmin cmax : Option CotaRacionalHibrida) (cond : CondicionHibrida)
    (excep : TipoExcepcion) (h : EstadoHechosHibridos) :
    evaluarReglaHibrida ⟨id, art, cert, .desbloqueada cat .activacionSupuesto u cmin cmax cond excep⟩ h ≠
      .incumple id := by
  have hCotas : evaluarCotasHibridas id .activacionSupuesto u cmin cmax h ≠ .incumple id := by
    unfold evaluarCotasHibridas
    cases (h.unidadValor != u)
    · cases h.valorNum with
      | none => simp
      | some v =>
          cases (h.valorDen == 0)
          · cases hDentro : (cumpleCotasHibridasQ v h.valorDen cmin cmax) <;> simp [hDentro]
          · simp
    · simp
  have hAux : evaluarConExcepcion id .activacionSupuesto u cmin cmax excep h ≠ .incumple id := by
    unfold evaluarConExcepcion
    cases excep with
    | sinExcepcion => exact hCotas
    | excepcionAcotada ke =>
        cases hE : buscarBoolClave h.excepciones ke with
        | none => simp [hE]
        | some b =>
            cases b with
            | false => simp [hE, hCotas]
            | true => simp [hE]
  unfold evaluarReglaHibrida
  cases hU : (u == .otraNoCanonica)
  · cases cond with
    | incondicional => simp [hU, hAux]
    | requierePremisa kp =>
        cases hP : buscarBoolClave h.premisas kp with
        | none => simp [hU, hP]
        | some b =>
            cases b with
            | false => simp [hU, hP]
            | true => simp [hU, hP, hAux]
  · simp [hU]

/-- En toda banda `[lo, hi]` con `bandaValida (some lo) (some hi) = true`, se cumple
    aritméticamente `lo.den > 0 ∧ hi.den > 0 ∧ lo.num * hi.den ≤ hi.num * lo.den`. -/
theorem f5b_sound_bandaValida_min_le_max (lo hi : CotaRacionalHibrida)
    (hv : bandaValida (some lo) (some hi) = true) :
    lo.den > 0 ∧ hi.den > 0 ∧ lo.num * Int.ofNat hi.den ≤ hi.num * Int.ofNat lo.den := by
  rcases lo with ⟨opL, numL, denL⟩
  rcases hi with ⟨opH, numH, denH⟩
  unfold bandaValida at hv
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hv
  rcases hv with ⟨⟨hlo, hhi⟩, hrest⟩
  refine ⟨hlo, hhi, ?_⟩
  cases opL <;> cases opH <;> simp at hrest
  · exact Int.le_of_eq hrest
  · exact Int.le_of_lt hrest
  · exact hrest
  · exact Int.le_of_lt hrest
  · exact Int.le_of_lt hrest

/-- Teorema constructivo universal de existencia de testigo racional (P1-08):
    toda banda declarada válida por `bandaValida` posee un número racional `xNum / xDen`
    (`xDen > 0`) que satisface simultáneamente `cmin` y `cmax` (`cumpleCotasHibridasQ = true`).
    Hace matemáticamente imposible que una banda válida sea lógicamente vacía. -/
theorem f5b_sound_bandaValida_existe_testigo (cmin cmax : Option CotaRacionalHibrida)
    (hv : bandaValida cmin cmax = true) :
    ∃ (xNum : Int) (xDen : Nat), xDen > 0 ∧ cumpleCotasHibridasQ xNum xDen cmin cmax = true := by
  cases cmin with
  | none =>
      cases cmax with
      | none => simp [bandaValida] at hv
      | some hi =>
          rcases hi with ⟨op, num, den⟩
          have hden : den > 0 := by
            unfold bandaValida at hv
            simp only [Bool.and_eq_true, decide_eq_true_eq] at hv
            exact hv.1
          have hden_b : (den == 0) = false := by cases den with | zero => omega | succ _ => rfl
          cases op
          · refine ⟨num - 1, den, hden, ?_⟩
            unfold cumpleCotasHibridasQ cumpleCotaHibridaQ
            have hpos : (0 : Int) < (den : Int) := by omega
            have hlt : (num - 1) * (den : Int) < num * (den : Int) := by
              rw [Int.sub_mul, Int.one_mul]; omega
            simpa [hden_b, Int.ofNat_eq_natCast] using hlt
          · refine ⟨num, den, hden, ?_⟩
            unfold cumpleCotasHibridasQ cumpleCotaHibridaQ
            simp [hden_b]
          · refine ⟨num, den, hden, ?_⟩
            unfold cumpleCotasHibridasQ cumpleCotaHibridaQ
            simp [hden_b]
          · simp [bandaValida] at hv
          · simp [bandaValida] at hv
  | some lo =>
      cases cmax with
      | none =>
          rcases lo with ⟨op, num, den⟩
          have hden : den > 0 := by
            unfold bandaValida at hv
            simp only [Bool.and_eq_true, decide_eq_true_eq] at hv
            exact hv.1
          have hden_b : (den == 0) = false := by cases den with | zero => omega | succ _ => rfl
          cases op
          · simp [bandaValida] at hv
          · simp [bandaValida] at hv
          · refine ⟨num, den, hden, ?_⟩
            unfold cumpleCotasHibridasQ cumpleCotaHibridaQ
            simp [hden_b]
          · refine ⟨num, den, hden, ?_⟩
            unfold cumpleCotasHibridasQ cumpleCotaHibridaQ
            simp [hden_b]
          · refine ⟨num + 1, den, hden, ?_⟩
            unfold cumpleCotasHibridasQ cumpleCotaHibridaQ
            have hpos : (0 : Int) < (den : Int) := by omega
            have hgt : num * (den : Int) < (num + 1) * (den : Int) := by
              rw [Int.add_mul, Int.one_mul]; omega
            simpa [hden_b, Int.ofNat_eq_natCast] using hgt
      | some hi =>
          rcases lo with ⟨opL, numL, denL⟩
          rcases hi with ⟨opH, numH, denH⟩
          unfold bandaValida at hv
          simp only [Bool.and_eq_true, decide_eq_true_eq] at hv
          rcases hv with ⟨⟨hlo_den, hhi_den⟩, hrest⟩
          have hlo_b : (denL == 0) = false := by cases denL with | zero => omega | succ _ => rfl
          have hhi_b : (denH == 0) = false := by cases denH with | zero => omega | succ _ => rfl
          have hmid_den : 2 * denL * denH > 0 := Nat.mul_pos (Nat.mul_pos (by decide) hlo_den) hhi_den
          have hmid_b : (2 * denL * denH == 0) = false := by
            cases h0 : (2 * denL * denH) with | zero => omega | succ _ => rfl
          have hlo_pos : (0 : Int) < (denL : Int) := by omega
          have hhi_pos : (0 : Int) < (denH : Int) := by omega
          have h2a : ((2 * denL * denH : Nat) : Int) = (denH : Int) * (denL : Int) + (denH : Int) * (denL : Int) := by
            have hnat : 2 * denL * denH = denH * denL + denH * denL := by
              rw [Nat.two_mul, Nat.add_mul, Nat.mul_comm denL denH]
            rw [hnat, Int.natCast_add, Int.natCast_mul]
          have h2b : ((2 * denL * denH : Nat) : Int) = (denL : Int) * (denH : Int) + (denL : Int) * (denH : Int) := by
            have hnat : 2 * denL * denH = denL * denH + denL * denH := by
              rw [Nat.two_mul, Nat.add_mul]
            rw [hnat, Int.natCast_add, Int.natCast_mul]
          have hA : (numL * (denH : Int) + numH * (denL : Int)) * (denL : Int) =
              numL * (denH : Int) * (denL : Int) + numH * (denL : Int) * (denL : Int) :=
            Int.add_mul _ _ _
          have hB : numL * ((2 * denL * denH : Nat) : Int) =
              numL * (denH : Int) * (denL : Int) + numL * (denH : Int) * (denL : Int) := by
            rw [h2a, Int.mul_add, Int.mul_assoc]
          have hC : (numL * (denH : Int) + numH * (denL : Int)) * (denH : Int) =
              numL * (denH : Int) * (denH : Int) + numH * (denL : Int) * (denH : Int) :=
            Int.add_mul _ _ _
          have hD : numH * ((2 * denL * denH : Nat) : Int) =
              numH * (denL : Int) * (denH : Int) + numH * (denL : Int) * (denH : Int) := by
            rw [h2b, Int.mul_add, Int.mul_assoc]
          cases opL <;> cases opH <;> simp at hrest
          · -- eq, eq
            have hval : numL * (denH : Int) = numH * (denL : Int) := by
              simpa [Int.ofNat_eq_natCast] using hrest
            refine ⟨numL, denL, hlo_den, ?_⟩
            unfold cumpleCotasHibridasQ cumpleCotaHibridaQ
            simp [hlo_b, hhi_b, Int.ofNat_eq_natCast, hval]
          · -- ge, lt
            have hlt : numL * (denH : Int) < numH * (denL : Int) := by
              simpa [Int.ofNat_eq_natCast] using hrest
            have hlt1 := Int.mul_lt_mul_of_pos_right hlt hlo_pos
            have hlt2 := Int.mul_lt_mul_of_pos_right hlt hhi_pos
            refine ⟨numL * (denH : Int) + numH * (denL : Int), 2 * denL * denH, hmid_den, ?_⟩
            unfold cumpleCotasHibridasQ cumpleCotaHibridaQ
            simp only [hmid_b, hlo_b, hhi_b, Bool.or_self, Bool.false_eq_true, ↓reduceIte,
              Bool.and_eq_true, decide_eq_true_eq, Int.ofNat_eq_natCast]
            constructor
            · rw [hA, hB]; omega
            · rw [hC, hD]; omega
          · -- ge, le
            have hle : numL * (denH : Int) ≤ numH * (denL : Int) := by
              simpa [Int.ofNat_eq_natCast] using hrest
            have hle1 := Int.mul_le_mul_of_nonneg_right hle (Int.le_of_lt hlo_pos)
            have hle2 := Int.mul_le_mul_of_nonneg_right hle (Int.le_of_lt hhi_pos)
            refine ⟨numL * (denH : Int) + numH * (denL : Int), 2 * denL * denH, hmid_den, ?_⟩
            unfold cumpleCotasHibridasQ cumpleCotaHibridaQ
            simp only [hmid_b, hlo_b, hhi_b, Bool.or_self, Bool.false_eq_true, ↓reduceIte,
              Bool.and_eq_true, decide_eq_true_eq, Int.ofNat_eq_natCast]
            constructor
            · rw [hA, hB]; omega
            · rw [hC, hD]; omega
          · -- gt, lt
            have hlt : numL * (denH : Int) < numH * (denL : Int) := by
              simpa [Int.ofNat_eq_natCast] using hrest
            have hlt1 := Int.mul_lt_mul_of_pos_right hlt hlo_pos
            have hlt2 := Int.mul_lt_mul_of_pos_right hlt hhi_pos
            refine ⟨numL * (denH : Int) + numH * (denL : Int), 2 * denL * denH, hmid_den, ?_⟩
            unfold cumpleCotasHibridasQ cumpleCotaHibridaQ
            simp only [hmid_b, hlo_b, hhi_b, Bool.or_self, Bool.false_eq_true, ↓reduceIte,
              Bool.and_eq_true, decide_eq_true_eq, Int.ofNat_eq_natCast]
            constructor
            · rw [hA, hB]; omega
            · rw [hC, hD]; omega
          · -- gt, le
            have hlt : numL * (denH : Int) < numH * (denL : Int) := by
              simpa [Int.ofNat_eq_natCast] using hrest
            have hlt1 := Int.mul_lt_mul_of_pos_right hlt hlo_pos
            have hlt2 := Int.mul_lt_mul_of_pos_right hlt hhi_pos
            refine ⟨numL * (denH : Int) + numH * (denL : Int), 2 * denL * denH, hmid_den, ?_⟩
            unfold cumpleCotasHibridasQ cumpleCotaHibridaQ
            simp only [hmid_b, hlo_b, hhi_b, Bool.or_self, Bool.false_eq_true, ↓reduceIte,
              Bool.and_eq_true, decide_eq_true_eq, Int.ofNat_eq_natCast]
            constructor
            · rw [hA, hB]; omega
            · rw [hC, hD]; omega

/-- Lema puente universal: si `clasificarArticulosNormaGo` retorna `some (_, _, _, rest)`,
    entonces `emparejarContextualesReglas` retorna exactamente `some rest`. -/
theorem f5b_sound_clasificar_implica_emparejar :
    ∀ (rs : List ReglaEjecutable) (hs : List ReglaHibrida)
      (artActual : Option String) (hasDir hasDesb : Bool) (cDir cGan cL4 d' g' l' : Nat)
      (rest : List ReglaHibrida),
      clasificarArticulosNormaGo artActual hasDir hasDesb cDir cGan cL4 rs hs = some (d', g', l', rest) →
      emparejarContextualesReglas rs hs = some rest
  | [], hs, artActual, hasDir, hasDesb, cDir, cGan, cL4, d', g', l', rest, h => by
      unfold clasificarArticulosNormaGo at h
      unfold emparejarContextualesReglas
      cases artActual with
      | none =>
          simp at h
          rcases h with ⟨_, _, _, rfl⟩
          rfl
      | some _ =>
          simp at h
          rcases h with ⟨_, _, _, rfl⟩
          rfl
  | r :: rs, hs, artActual, hasDir, hasDesb, cDir, cGan, cL4, d', g', l', rest, h => by
      unfold clasificarArticulosNormaGo at h
      unfold emparejarContextualesReglas
      dsimp only at h
      cases hDir : r.evaluacionDirecta
      · simp [hDir] at h ⊢
        cases hs with
        | nil => simp at h
        | cons x xs =>
            dsimp only at h ⊢
            split at h
            · rename_i hEq
              simp [hEq]
              exact f5b_sound_clasificar_implica_emparejar rs xs _ _ _ _ _ _ d' g' l' rest h
            · cases h
      · simp [hDir] at h ⊢
        exact f5b_sound_clasificar_implica_emparejar rs hs _ _ _ _ _ _ d' g' l' rest h

/-- Lema puente universal: derivar cobertura exacta de artículos implica correspondencia
    1-a-1 exacta con `transformacionCompatible` de todas las reglas contextuales del área. -/
theorem f5b_sound_cobertura_implica_correspondencia :
    ∀ (ms : List ModeloNorma) (hs : List ReglaHibrida) (d g l d' g' l' : Nat),
      coberturaArticulosAreaGo d g l ms hs = some (d', g', l') →
      correspondenciaContextualesAreaGo ms hs = true
  | [], [], _, _, _, _, _, _, _ => rfl
  | [], _ :: _, _, _, _, _, _, _, h => by
      unfold coberturaArticulosAreaGo at h
      cases h
  | m :: ms, hs, d, g, l, d', g', l', h => by
      unfold coberturaArticulosAreaGo at h
      unfold correspondenciaContextualesAreaGo
      cases hNorma : clasificarArticulosNormaGo none false false d g l m.reglas hs with
      | none => simp [hNorma] at h
      | some res =>
          rcases res with ⟨d1, g1, l1, rest⟩
          simp [hNorma] at h
          have hEmp := f5b_sound_clasificar_implica_emparejar m.reglas hs none false false d g l d1 g1 l1 rest hNorma
          simp [hEmp]
          exact f5b_sound_cobertura_implica_correspondencia ms rest d1 g1 l1 d' g' l' h

end LeyesEc.Fase5.MotorHibrido
