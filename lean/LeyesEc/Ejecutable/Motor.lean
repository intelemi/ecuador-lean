-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Basic

namespace LeyesEc.Ejecutable

inductive AreaTematica where
  | a1TributarioFinanciero
  | a2LaboralSeguridadSocial
  | a3SocietarioMercantilCivil
  | a4ProcesalPenalAdministrativo
  | a5ConstitucionalTerritorialDerechos
  | a6SectorialEconomicoSocial
  deriving Repr, DecidableEq, BEq

inductive TipoPlazo where
  | calendario
  | habil
  deriving Repr, DecidableEq, BEq

inductive UnidadMedida where
  | centavosUsd
  | puntosBase
  | dias
  | diasHabiles
  | meses
  | anios
  | horas
  | sbu
  | fraccionBasica
  | porMil
  | otra
  deriving Repr, DecidableEq, BEq

inductive TipoRegla where
  | plazo
  | tasa
  | umbral
  | sancion
  | obligacion
  | prohibicion
  | l4Abstencion
  | estructural
  deriving Repr, DecidableEq, BEq

inductive OperadorCota where
  | lt
  | le
  | eq
  | ge
  | gt
  deriving Repr, DecidableEq, BEq

/-- Cota numérica racional exacta `num / den` (`den > 0`), sin pérdida por truncamiento
    (p. ej. `0,005 %` = `5 / 10` puntos base, `0,001 %` = `1 / 10` puntos base). -/
structure CotaRacional where
  op : OperadorCota
  num : Int
  den : Nat := 1
  deriving Repr, DecidableEq, BEq

structure Trazabilidad where
  slug : String
  articuloId : String
  deriving Repr, DecidableEq, BEq

inductive Veredicto where
  | cumple (traza : Trazabilidad) (detalle : String)
  | incumple (traza : Trazabilidad) (detalle : String)
  | monto (traza : Trazabilidad) (centavos : Int)
  | plazo (traza : Trazabilidad) (cantidad : Nat) (tipo : TipoPlazo) (unidad : UnidadMedida)
  | sancion (traza : Trazabilidad) (minCentavos : Int) (maxCentavos : Int)
  | tasa (traza : Trazabilidad) (puntosBaseNum : Int) (puntosBaseDen : Nat)
  | noAplica (traza : Trazabilidad)
  | indeterminadoL4 (traza : Trazabilidad) (motivo : String)
  deriving Repr, DecidableEq, BEq

structure ContextoCaso where
  sujeto : String := "general"
  montoCentavos : Option Int := none
  baseMonetariaCentavos : Option Int := none
  tasaPuntosBaseNum : Option Int := none
  tasaPuntosBaseDen : Nat := 1
  plazoCantidad : Option Nat := none
  tipoPlazo : TipoPlazo := .calendario
  unidadPlazo : UnidadMedida := .dias
  sbuCentavos : Int := 46000
  fbCentavos : Int := 1172200
  hechos : List (String × Bool) := []
  filtroArticulo : Option String := none
  deriving Repr, DecidableEq, BEq

structure ReglaEjecutable where
  id : String
  articuloId : String
  tipo : TipoRegla
  sujeto : String
  unidad : UnidadMedida
  cotaMin : Option CotaRacional
  cotaMax : Option CotaRacional
  excluye : Bool
  evaluacionDirecta : Bool
  claveHecho : String
  deriving Repr, DecidableEq, BEq

structure ModeloNorma where
  slug : String
  area : AreaTematica
  totalUnidadesCorpus : Nat
  totalUnidadesVigentes : Nat
  articulosEjecutables : List String
  articulosL4 : List String
  articulosEstructurales : List String
  reglas : List ReglaEjecutable
  deriving Repr, DecidableEq, BEq

structure ResumenUnidadesArea where
  totalCorpus : Nat
  totalVigentes : Nat
  ejecutables : Nat
  l4 : Nat
  estructurales : Nat
  totalReglas : Nat
  reglasDirectas : Nat
  reglasContextuales : Nat
  deriving Repr, DecidableEq, BEq

def contieneStr (xs : List String) (x : String) : Bool :=
  match xs with
  | [] => false
  | h :: t => if h == x then true else contieneStr t x

/-- Extrae en orden canónico los IDs vigentes de una norma del corpus verificado. -/
def idsVigentesCorpus (n : LeyesEc.Norma) : List String :=
  (n.unidades.filter (fun u => u.estado == .vigente)).map (fun u => u.id)

/-- Verifica en tiempo lineal O(N) que `(s1, s2, s3)` es una partición disjunta y exhaustiva
    de la lista exacta de IDs vigentes del corpus `vs` (sin inventar, omitir ni sustituir IDs). -/
def particionExactaCorpus : List String → List String → List String → List String → Bool
  | [], [], [], [] => true
  | s1, s2, s3, v :: vs =>
      match s1 with
      | a :: s1' =>
          if a == v then particionExactaCorpus s1' s2 s3 vs
          else match s2 with
          | b :: s2' =>
              if b == v then particionExactaCorpus s1 s2' s3 vs
              else match s3 with
              | c :: s3' => if c == v then particionExactaCorpus s1 s2 s3' vs else false
              | [] => false
          | [] =>
              match s3 with
              | c :: s3' => if c == v then particionExactaCorpus s1 s2 s3' vs else false
              | [] => false
      | [] =>
          match s2 with
          | b :: s2' =>
              if b == v then particionExactaCorpus [] s2' s3 vs
              else match s3 with
              | c :: s3' => if c == v then particionExactaCorpus [] s2 s3' vs else false
              | [] => false
          | [] =>
              match s3 with
              | c :: s3' => if c == v then particionExactaCorpus [] [] s3' vs else false
              | [] => false
  | _, _, _, [] => false

/-- Verifica que el conjunto de `articuloId` distintos en `rs` coincide EXACTAMENTE con `s1`:
    todo artículo ejecutable tiene al menos una regla y ninguna regla apunta fuera de `s1`. -/
def reglasCubrenExactamenteGo : Nat → List String → List ReglaEjecutable → Bool
  | _, [], [] => true
  | _, _ :: _, [] => false
  | _, [], _ :: _ => false
  | 0, _, _ => false
  | n + 1, a :: as, r :: rs =>
      if r.articuloId == a then
        match rs with
        | r2 :: _ =>
            if r2.articuloId == a then reglasCubrenExactamenteGo n (a :: as) rs
            else reglasCubrenExactamenteGo n as rs
        | [] => as.isEmpty
      else false

def reglasCubrenExactamente (s1 : List String) (rs : List ReglaEjecutable) : Bool :=
  reglasCubrenExactamenteGo (s1.length + rs.length + 1) s1 rs

/-- Invariante estricto de fidelidad al corpus: vincula el modelo contra la norma canónica
    `LeyesEc.Corpus.<slug>`, exigiendo slug idéntico, conteo exacto de unidades totales y vigentes,
    partición 1-a-1 sin sustituciones ni omisiones de todos los IDs vigentes del corpus,
    y cobertura exacta 1-a-1 entre `articulosEjecutables` y las reglas compiladas. -/
def modeloFielAlCorpus (m : ModeloNorma) (n : LeyesEc.Norma) : Bool :=
  let s1 := m.articulosEjecutables
  let s2 := m.articulosL4
  let s3 := m.articulosEstructurales
  let vig := idsVigentesCorpus n
  (m.slug == n.slug) &&
  Nat.beq m.totalUnidadesCorpus n.unidades.length &&
  Nat.beq m.totalUnidadesVigentes vig.length &&
  Nat.beq (s1.length + s2.length + s3.length) vig.length &&
  particionExactaCorpus s1 s2 s3 vig &&
  reglasCubrenExactamente s1 m.reglas

def resumenDeModelos (ms : List ModeloNorma) : ResumenUnidadesArea :=
  ms.foldl
    (fun acc m =>
      let dir := (m.reglas.filter (fun r => r.evaluacionDirecta)).length
      let ctx := m.reglas.length - dir
      { totalCorpus := acc.totalCorpus + m.totalUnidadesCorpus
        totalVigentes := acc.totalVigentes + m.totalUnidadesVigentes
        ejecutables := acc.ejecutables + m.articulosEjecutables.length
        l4 := acc.l4 + m.articulosL4.length
        estructurales := acc.estructurales + m.articulosEstructurales.length
        totalReglas := acc.totalReglas + m.reglas.length
        reglasDirectas := acc.reglasDirectas + dir
        reglasContextuales := acc.reglasContextuales + ctx })
    { totalCorpus := 0, totalVigentes := 0, ejecutables := 0, l4 := 0,
      estructurales := 0, totalReglas := 0, reglasDirectas := 0, reglasContextuales := 0 }

/-- Comparación exacta entre fracción `xNum / xDen` y cota racional `c.num / c.den` (`den > 0`). -/
def cumpleCotaQ (xNum : Int) (xDen : Nat) (c : CotaRacional) : Bool :=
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

def cumpleCotasQ (xNum : Int) (xDen : Nat) (cmin cmax : Option CotaRacional) : Bool :=
  let okMin := match cmin with | none => true | some c => cumpleCotaQ xNum xDen c
  let okMax := match cmax with | none => true | some c => cumpleCotaQ xNum xDen c
  okMin && okMax

def buscarHecho (hechos : List (String × Bool)) (clave : String) : Option Bool :=
  match hechos with
  | [] => none
  | (k, v) :: rest => if k == clave then some v else buscarHecho rest clave

def sujetoCompatible (reglaSujeto ctxSujeto : String) : Bool :=
  reglaSujeto == "general" || ctxSujeto == "general" || reglaSujeto == ctxSujeto

def tipoPlazoDeUnidad : UnidadMedida → TipoPlazo
  | .diasHabiles => .habil
  | _ => .calendario

/-- Convierte una cota racional en unidad monetaria o salarial a cota racional exacta en centavos USD.
    Rechaza (`none`) unidades no monetarias como días, años o porcentajes sin base monetaria. -/
def cotaACentavosQ (c : CotaRacional) (u : UnidadMedida) (ctx : ContextoCaso) : Option CotaRacional :=
  if c.den == 0 then none
  else match u with
  | .centavosUsd => some c
  | .sbu => some ⟨c.op, c.num * ctx.sbuCentavos, c.den * 100⟩
  | .fraccionBasica => some ⟨c.op, c.num * ctx.fbCentavos, c.den * 100⟩
  | .puntosBase =>
      match ctx.baseMonetariaCentavos with
      | some base => some ⟨c.op, c.num * base, c.den * 10000⟩
      | none => none
  | .porMil =>
      match ctx.baseMonetariaCentavos with
      | some base => some ⟨c.op, c.num * base, c.den * 10000⟩
      | none => none
  | _ => none

def cotaACentavosTecho (c : CotaRacional) : Int :=
  if c.den == 0 then 0
  else if c.num ≥ 0 then (c.num + Int.ofNat c.den - 1) / Int.ofNat c.den
  else c.num / Int.ofNat c.den

def cotaACentavosPiso (c : CotaRacional) : Int :=
  if c.den == 0 then 0 else c.num / Int.ofNat c.den

def evaluarRegla (slug : String) (r : ReglaEjecutable) (ctx : ContextoCaso) : Veredicto :=
  let tr : Trazabilidad := ⟨slug, r.articuloId⟩
  if !sujetoCompatible r.sujeto ctx.sujeto then
    .noAplica tr
  else if !r.evaluacionDirecta then
    .indeterminadoL4 tr "fragmento_contextual_o_multiclausula_requiere_motor_profundo"
  else
    match r.tipo with
    | .l4Abstencion =>
        .indeterminadoL4 tr "principio_abierto_o_declarativo_L4"
    | .estructural =>
        .noAplica tr
    | .plazo =>
        match ctx.plazoCantidad with
        | some q =>
            if ctx.unidadPlazo != r.unidad || ctx.tipoPlazo != tipoPlazoDeUnidad r.unidad then
              .noAplica tr
            else
              let dentro := cumpleCotasQ (Int.ofNat q) 1 r.cotaMin r.cotaMax
              if r.excluye then
                if dentro then .noAplica tr else .cumple tr r.id
              else
                if dentro then .cumple tr r.id else .incumple tr r.id
        | none =>
            let refVal : Nat :=
              match r.cotaMax, r.cotaMin with
              | some c, _ => (cotaACentavosPiso c).toNat
              | none, some c => (cotaACentavosPiso c).toNat
              | none, none => 0
            .plazo tr refVal (tipoPlazoDeUnidad r.unidad) r.unidad
    | .tasa =>
        match ctx.tasaPuntosBaseNum with
        | some pbNum =>
            if ctx.tasaPuntosBaseDen == 0 then
              .indeterminadoL4 tr "denominador_cero"
            else
              let dentro := cumpleCotasQ pbNum ctx.tasaPuntosBaseDen r.cotaMin r.cotaMax
              if r.excluye then
                if dentro then .noAplica tr else .cumple tr r.id
              else
                if dentro then .cumple tr r.id else .incumple tr r.id
        | none =>
            match r.cotaMin, r.cotaMax with
            | some c, _ => .tasa tr c.num c.den
            | none, some c => .tasa tr c.num c.den
            | none, none => .noAplica tr
    | .umbral =>
        let cminOpt := match r.cotaMin with | none => some none | some c => (cotaACentavosQ c r.unidad ctx).map some
        let cmaxOpt := match r.cotaMax with | none => some none | some c => (cotaACentavosQ c r.unidad ctx).map some
        match cminOpt, cmaxOpt with
        | some cmin', some cmax' =>
            match ctx.montoCentavos with
            | some m =>
                let dentro := cumpleCotasQ m 1 cmin' cmax'
                if r.excluye then
                  if dentro then .noAplica tr else .cumple tr r.id
                else
                  if dentro then .cumple tr r.id else .incumple tr r.id
            | none =>
                match cmin', cmax' with
                | some c, _ => .monto tr (cotaACentavosTecho c)
                | none, some c => .monto tr (cotaACentavosPiso c)
                | none, none => .noAplica tr
        | _, _ =>
            .indeterminadoL4 tr "unidad_no_monetaria_o_requiere_base"
    | .sancion =>
        let cminOpt := match r.cotaMin with | none => some none | some c => (cotaACentavosQ c r.unidad ctx).map some
        let cmaxOpt := match r.cotaMax with | none => some none | some c => (cotaACentavosQ c r.unidad ctx).map some
        match cminOpt, cmaxOpt with
        | some cmin', some cmax' =>
            match ctx.montoCentavos with
            | some m =>
                let dentro := cumpleCotasQ m 1 cmin' cmax'
                if r.excluye then
                  if dentro then .noAplica tr else .cumple tr r.id
                else
                  if dentro then .cumple tr r.id else .incumple tr r.id
            | none =>
                match cmin', cmax' with
                | some clo, some chi => .sancion tr (cotaACentavosTecho clo) (cotaACentavosPiso chi)
                | some clo, none => .sancion tr (cotaACentavosTecho clo) (cotaACentavosTecho clo)
                | none, some chi => .sancion tr 0 (cotaACentavosPiso chi)
                | none, none => .indeterminadoL4 tr "sancion_sin_cotas"
        | _, _ =>
            .indeterminadoL4 tr "sancion_requiere_base_monetaria_o_unidad_incompatible"
    | .obligacion =>
        let val :=
          match buscarHecho ctx.hechos r.claveHecho with
          | some b => some b
          | none => buscarHecho ctx.hechos "obligacion_cumplida"
        match val with
        | some true => .cumple tr r.id
        | some false => .incumple tr r.id
        | none => .noAplica tr
    | .prohibicion =>
        let val :=
          match buscarHecho ctx.hechos r.claveHecho with
          | some b => some b
          | none => buscarHecho ctx.hechos "conducta_prohibida"
        match val with
        | some true => .incumple tr r.id
        | some false => .cumple tr r.id
        | none => .noAplica tr

/-- Evaluador general sobre un `ModeloNorma`.
    - Con `filtroArticulo = some aid`: devuelve el veredicto explícito de L4, estructural,
      reglas del artículo, o `.noAplica` explícito si `aid` no existe como unidad vigente.
    - Sin filtro (`none`): evalúa todas las reglas operativas e incluye los veredictos explícitos
      de abstención L4 y estructurales para no omitir ninguna unidad vigente. -/
def evaluarNorma (m : ModeloNorma) (ctx : ContextoCaso) : List Veredicto :=
  match ctx.filtroArticulo with
  | some aid =>
      if contieneStr m.articulosL4 aid then
        [.indeterminadoL4 ⟨m.slug, aid⟩ "principio_abierto_o_declarativo_L4"]
      else if contieneStr m.articulosEstructurales aid then
        [.noAplica ⟨m.slug, aid⟩]
      else if contieneStr m.articulosEjecutables aid then
        (m.reglas.filter (fun r => r.articuloId == aid)).map (evaluarRegla m.slug · ctx)
      else
        [.noAplica ⟨m.slug, aid⟩]
  | none =>
      m.reglas.map (evaluarRegla m.slug · ctx) ++
      m.articulosL4.map (fun aid => .indeterminadoL4 ⟨m.slug, aid⟩ "principio_abierto_o_declarativo_L4") ++
      m.articulosEstructurales.map (fun aid => .noAplica ⟨m.slug, aid⟩)

theorem evaluarNorma_abstiene_en_L4 (m : ModeloNorma) (ctx : ContextoCaso) (aid : String)
    (hFiltro : ctx.filtroArticulo = some aid)
    (hL4 : contieneStr m.articulosL4 aid = true) :
    evaluarNorma m ctx = [.indeterminadoL4 ⟨m.slug, aid⟩ "principio_abierto_o_declarativo_L4"] := by
  simp [evaluarNorma, hFiltro, hL4]

theorem cumpleCotaQ_rango_cerrado_entero (x lo hi : Int) :
    cumpleCotasQ x 1 (some ⟨.ge, lo, 1⟩) (some ⟨.le, hi, 1⟩) = true ↔ (lo ≤ x ∧ x ≤ hi) := by
  simp [cumpleCotasQ, cumpleCotaQ]

theorem cotaACentavosQ_rechaza_unidad_no_monetaria (c : CotaRacional) (ctx : ContextoCaso) :
    cotaACentavosQ c .anios ctx = none := by
  unfold cotaACentavosQ
  split <;> rfl

end LeyesEc.Ejecutable
