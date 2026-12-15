/-!
# LeyesEc.Basic: núcleo formal estructural del corpus de leyes de Ecuador

Arquitectura unificada (Paso 2A) sobre el corpus canónico JSONL (`corpus/normas.jsonl` y
`corpus/articulos/<slug>.jsonl`, 441 leyes vigentes, 31.574 unidades).

Solo núcleo de Lean 4 (sin Mathlib), pruebas completas verificadas por el kernel sin axiomas personalizados.
Todas las comprobaciones estructurales son funciones decidibles por recursión estructural
que el kernel de Lean verifica mediante `decide +kernel`:
  1. Esqueleto del corpus (`Norma`, `normaValida`, `todosUnicos`, `estrictamenteOrdenadaStr`).
  2. Grafo de citas y remisiones (`fallasGrupo`, `recorrer`, `fueraDelCorpus` + teorema `fueraDelCorpus_correcto`).
  3. Integridad legislativa:
     - Numeración (`ordenada`, `duplicados`, `huecos`, `analiza`),
     - Jerarquía constitucional Art. 425 / Art. 133 CRE (`rangoInferior`, `porDecretoLey`, `pares`),
     - Remisiones a normas derogadas e instituciones suprimidas (`resumenNormasSuprimidas`, `resumenInstituciones`).
-/

namespace LeyesEc

-- ============================================================================
-- 1. Esqueleto del corpus (441 normas vigentes y sus unidades)
-- ============================================================================

/-- Clasificación normativa según `corpus/normas.jsonl`. -/
inductive TipoNorma where
  | constitucion
  | codigoOrganico
  | leyOrganica
  | codigo
  | leyOrdinaria
  | decretoLey
  deriving DecidableEq, Repr

/-- Estado de vigencia de una unidad en `corpus/articulos/<slug>.jsonl`. -/
inductive EstadoUnidad where
  | vigente
  | derogado
  | inconstitucional
  | modulado
  deriving DecidableEq, Repr

/-- Unidad normativa (artículo, disposición o sección con ancla propia). -/
structure Unidad where
  id : String
  estado : EstadoUnidad
  deriving DecidableEq, Repr

/-- Norma vigente del corpus con su rango Art. 425 CRE y lista ordenada de unidades. -/
structure Norma where
  slug : String
  tipo : TipoNorma
  jerarquia : Nat
  unidades : List Unidad
  deriving DecidableEq, Repr

/-- Rango esperado en la pirámide del Art. 425 de la Constitución del Ecuador. -/
def jerarquiaEsperada : TipoNorma → Nat
  | .constitucion => 1
  | .codigoOrganico => 3
  | .leyOrganica => 3
  | .codigo => 4
  | .leyOrdinaria => 4
  | .decretoLey => 4

/-- Coherencia entre el tipo normativo y el rango numérico `jerarquia_art425`. -/
def jerarquiaValida (t : TipoNorma) (j : Nat) : Bool :=
  Nat.beq (jerarquiaEsperada t) j

/-- Comparación lexicográfica estricta sobre bytes UTF-8 (reducible en el kernel,
    se detiene en el primer byte distinto). -/
def bytesLtAt (ba bb : ByteArray) (na nb : Nat) : Nat → Nat → Bool
  | 0, _ => false
  | fuel + 1, i =>
    if Nat.ble na i then Nat.blt i nb
    else if Nat.ble nb i then false
    else
      let ca := (ba.get! i).toNat
      let cb := (bb.get! i).toNat
      if Nat.beq ca cb then bytesLtAt ba bb na nb fuel (i + 1)
      else Nat.blt ca cb

/-- Recorre la lista calculando `toByteArray` una sola vez por cadena. -/
def estOrdBytesAux (pa : ByteArray) (na : Nat) : List String → Bool
  | [] => true
  | b :: rs =>
    let nb := b.utf8ByteSize
    let pb := b.toByteArray
    bytesLtAt pa pb na nb (min na nb + 1) 0 && estOrdBytesAux pb nb rs

/-- Orden lexicográfico estricto sobre cadenas: implica unicidad total de claves. -/
def estrictamenteOrdenadaStr : List String → Bool
  | [] => true
  | a :: rs => estOrdBytesAux a.toByteArray a.utf8ByteSize rs

/-- Clave numérica rápida para agrupar cadenas por longitud y últimos 3 bytes UTF-8.
    Cadenas iguales siempre producen la misma clave, garantizando completitud tras ordenar. -/
def strKey (s : String) : Nat :=
  let n := s.utf8ByteSize
  let b := s.toByteArray
  let c1 := if Nat.ble 1 n then (b.get! (n - 1)).toNat else 0
  let c2 := if Nat.ble 2 n then (b.get! (n - 2)).toNat else 0
  let c3 := if Nat.ble 3 n then (b.get! (n - 3)).toNat else 0
  ((n * 256 + c3) * 256 + c2) * 256 + c1

/-- Comprobación directa de unicidad para listas pequeñas (`String.beq` nativo). -/
def noEstaEn (x : String) : List String → Bool
  | [] => true
  | y :: ys => !(x == y) && noEstaEn x ys

def sinDupDirecto : List String → Bool
  | [] => true
  | x :: xs => noEstaEn x xs && sinDupDirecto xs

/-- Fusión estructural estable por clave `Nat` (sin recursión bien fundada). -/
def mergeKeyStep (x : Nat × String) (xs : List (Nat × String))
    (rec_xs : List (Nat × String) → List (Nat × String)) :
    List (Nat × String) → List (Nat × String)
  | [] => x :: xs
  | y :: ys =>
    if Nat.ble x.1 y.1 then x :: rec_xs (y :: ys)
    else y :: mergeKeyStep x xs rec_xs ys

def mergeKey : List (Nat × String) → List (Nat × String) → List (Nat × String)
  | [], ys => ys
  | x :: xs, ys => mergeKeyStep x xs (mergeKey xs) ys

def mergePassKey : List (List (Nat × String)) → Option (List (Nat × String)) → List (List (Nat × String))
  | [], none => []
  | [], some prev => [prev]
  | x :: xs, none => mergePassKey xs (some x)
  | x :: xs, some prev => mergeKey prev x :: mergePassKey xs none

/-- Ordenación por fusión bottom-up con combustible acotado (`2^fuel` elementos).
    Si se agota el combustible devuelve `none` (falla de forma segura). -/
def sortKeyFuel : Nat → List (List (Nat × String)) → Option (List (Nat × String))
  | _, [] => some []
  | _, [a] => some a
  | 0, _ => none
  | fuel + 1, xss => sortKeyFuel fuel (mergePassKey xss none)

def mapKeySingle : List String → List (List (Nat × String))
  | [] => []
  | s :: ss => [(strKey s, s)] :: mapKeySingle ss

/-- Verifica que dentro de cada grupo con igual `strKey` no haya dos cadenas iguales. -/
def sinDupEnGrupo (k : Nat) (s : String) : List (Nat × String) → Bool
  | [] => true
  | (k2, s2) :: rest =>
    if Nat.beq k k2 then !(s == s2) && sinDupEnGrupo k s rest
    else true

def sinDupOrdenadoKey : List (Nat × String) → Bool
  | [] => true
  | (k, s) :: rest => sinDupEnGrupo k s rest && sinDupOrdenadoKey rest

/-- Verdadero si todas las cadenas de `xs` son distintas dos a dos (cubre hasta 16.384 elementos). -/
def todosUnicos (xs : List String) : Bool :=
  if Nat.ble xs.length 64 then sinDupDirecto xs
  else
    match sortKeyFuel 14 (mapKeySingle xs) with
    | some sorted => sinDupOrdenadoKey sorted
    | none => false

/-- Invariante estructural completo de una norma del corpus:
    slug no vacío, rango Art. 425 coherente con el tipo, conteo exacto no nulo de unidades,
    todos los IDs de unidad no vacíos y únicos dentro de la norma. -/
def normaValida (n : Norma) (nUnidades : Nat) : Bool :=
  !(n.slug == "") &&
  jerarquiaValida n.tipo n.jerarquia &&
  Nat.beq n.unidades.length nUnidades &&
  Nat.ble 1 nUnidades &&
  n.unidades.all (fun u => !(u.id == "")) &&
  todosUnicos (n.unidades.map (·.id))

/-- Suma de longitudes de un catálogo `(slug, tipo, jerarquia, nUnidades)`. -/
def totalUnidadesCatalogo (cat : List (String × TipoNorma × Nat × Nat)) : Nat :=
  cat.foldl (fun acc e => acc + e.2.2.2) 0

/-- Todos los registros del catálogo respetan Art. 425 y tienen ≥ 1 unidad. -/
def catalogoMetadatosValidos (cat : List (String × TipoNorma × Nat × Nat)) : Bool :=
  cat.all fun e => !(e.1 == "") && jerarquiaValida e.2.1 e.2.2.1 && Nat.ble 1 e.2.2.2

/-- Distribución certificada de normas por `TipoNorma` sobre `catalogoNormas`. -/
structure DistTipos where
  constitucion : Nat
  codigoOrganico : Nat
  leyOrganica : Nat
  codigo : Nat
  leyOrdinaria : Nat
  decretoLey : Nat
  deriving DecidableEq, Repr

def contarTiposCatalogo (cat : List (String × TipoNorma × Nat × Nat)) : DistTipos :=
  cat.foldl (fun a e =>
    match e.2.1 with
    | .constitucion => { a with constitucion := a.constitucion + 1 }
    | .codigoOrganico => { a with codigoOrganico := a.codigoOrganico + 1 }
    | .leyOrganica => { a with leyOrganica := a.leyOrganica + 1 }
    | .codigo => { a with codigo := a.codigo + 1 }
    | .leyOrdinaria => { a with leyOrdinaria := a.leyOrdinaria + 1 }
    | .decretoLey => { a with decretoLey := a.decretoLey + 1 }) ⟨0, 0, 0, 0, 0, 0⟩

/-- Distribución certificada de unidades por `EstadoUnidad`. -/
structure DistEstados where
  vigente : Nat
  derogado : Nat
  inconstitucional : Nat
  modulado : Nat
  deriving DecidableEq, Repr

def contarEstadosNorma (n : Norma) : DistEstados :=
  n.unidades.foldl (fun a u =>
    match u.estado with
    | .vigente => { a with vigente := a.vigente + 1 }
    | .derogado => { a with derogado := a.derogado + 1 }
    | .inconstitucional => { a with inconstitucional := a.inconstitucional + 1 }
    | .modulado => { a with modulado := a.modulado + 1 }) ⟨0, 0, 0, 0⟩

def sumarDistEstados (xs : List DistEstados) : DistEstados :=
  xs.foldl (fun a b => {
    vigente := a.vigente + b.vigente
    derogado := a.derogado + b.derogado
    inconstitucional := a.inconstitucional + b.inconstitucional
    modulado := a.modulado + b.modulado
  }) ⟨0, 0, 0, 0⟩

-- ============================================================================
-- 2. Grafo de citas y remisiones (F5.1)
-- ============================================================================

/-- Referencia extraída del texto normativo de una unidad activa, agrupada por norma destino.
    - `sitio`: id de la unidad que cita.
    - `unidad`: id de la unidad citada, o `""` si la cita es a la norma entera.
    - `pu`: posición esperada en `destino.unidades` (o fuera de rango si no existe). -/
structure RefU where
  sitio : String
  unidad : String
  pu : Nat
  deriving DecidableEq, Repr

/-- Categoría de falla de una referencia comprobada contra una norma del corpus. -/
inductive Falla where
  /-- La norma existe y no tiene la unidad citada. -/
  | inexistente
  /-- La unidad citada existe pero consta como derogada. -/
  | derogado
  /-- La unidad citada existe pero consta como inconstitucional. -/
  | inconstitucional
  /-- El generador asignó una posición errónea (invariante: nunca debe ocurrir). -/
  | posicion
  deriving DecidableEq, Repr

/-- Falla según el estado de vigencia de la unidad encontrada.
    Una unidad `vigente` o `modulado` sigue rigiendo y no produce falla. -/
def fallaEstado (u : Unidad) : Option Falla :=
  match u.estado with
  | .derogado => some .derogado
  | .inconstitucional => some .inconstitucional
  | .vigente => none
  | .modulado => none

/-- Recorrido lineal certificado sobre `n.unidades` con las referencias ordenadas por `pu`.
    Detecta explícitamente posiciones descendentes (`r.pu < i` → `.posicion`). Si `pu` apunta al `id`
    buscado, resuelve en O(1); si no, recorre `n.unidades` entera para probar de forma exhaustiva la
    ausencia (`inexistente`) o delatar un índice erróneo (`posicion`). -/
def recorrer (n : Norma) : List Unidad → Nat → List RefU → List (String × String × Falla)
  | _, _, [] => []
  | us, i, r :: rs =>
    if Nat.blt r.pu i then
      (r.sitio, r.unidad, .posicion) :: recorrer n us i rs
    else
      let us' := us.drop (r.pu - i)
      let j := r.pu
      let f : Option Falla :=
        if r.unidad == "" then none
        else match us'.head? with
          | some u =>
            if u.id == r.unidad then fallaEstado u
            else if n.unidades.any (fun v => v.id == r.unidad) then some .posicion
            else some .inexistente
          | none =>
            if n.unidades.any (fun v => v.id == r.unidad) then some .posicion
            else some .inexistente
      match f with
      | some f => (r.sitio, r.unidad, f) :: recorrer n us' j rs
      | none => recorrer n us' j rs

/-- Lista exacta de referencias rotas de un grupo `(origen, destino)`. Lista vacía = 100 % válidas. -/
def fallasGrupo (n : Norma) (rs : List RefU) : List (String × String × Falla) :=
  recorrer n n.unidades 0 rs

/-- Tabla de alias del corpus particionada por longitud en bytes UTF-8. -/
abbrev Cubetas := List (Nat × List String)

/-- Lista plana de todos los alias de la tabla. -/
def todos (t : Cubetas) : List String := t.flatMap (·.2)

/-- Invariante: cada alias está en la cubeta de su longitud exacta en bytes UTF-8. -/
def bienCubetada (t : Cubetas) : Bool :=
  t.all fun p => p.2.all fun a => Nat.beq a.utf8ByteSize p.1

theorem bienCubetada_append (a b : Cubetas) :
    bienCubetada (a ++ b) = (bienCubetada a && bienCubetada b) := by
  simp [bienCubetada, List.all_append]

/-- Alias de longitud `k` bytes UTF-8. -/
def cubeta (t : Cubetas) (k : Nat) : List String :=
  (t.filter fun p => Nat.beq p.1 k).flatMap (·.2)

/-- Verdadero si ningún nombre citado pertenece a la tabla de alias de las 441 normas. -/
def fueraDelCorpus (t : Cubetas) (citas : List (String × String)) : Bool :=
  citas.all fun c => !((cubeta t c.2.utf8ByteSize).contains c.2)

/-- Teorema de corrección del filtro por cubetas:
    si la tabla está bien cubetada y `fueraDelCorpus` retorna `true`, entonces ninguno de los
    nombres citados existe en `todos t` (las 441 leyes vigentes del corpus). -/
theorem fueraDelCorpus_correcto (t : Cubetas) (citas : List (String × String))
    (hb : bienCubetada t = true) (hf : fueraDelCorpus t citas = true) :
    ∀ c ∈ citas, c.2 ∉ todos t := by
  intro c hc hmem
  simp only [fueraDelCorpus, List.all_eq_true] at hf
  have h := hf c hc
  simp only [todos, List.mem_flatMap] at hmem
  obtain ⟨p, hp, ha⟩ := hmem
  simp only [bienCubetada, List.all_eq_true] at hb
  have hlen : c.2.utf8ByteSize = p.1 := by
    have := hb p hp c.2 ha
    exact Nat.eq_of_beq_eq_true this
  have hmem_cubeta : c.2 ∈ cubeta t c.2.utf8ByteSize := by
    simp only [cubeta, List.mem_flatMap, List.mem_filter]
    exact ⟨p, ⟨hp, by simp [hlen]⟩, ha⟩
  simp_all

/-- Resumen aritmético de citas por shard para agregación verificada. -/
structure ResumenCitas where
  totalRefs : Nat
  internas : Nat
  externas : Nat
  validas : Nat
  inexistentes : Nat
  derogadas : Nat
  inconstitucionales : Nat
  erroresPosicion : Nat
  normasFuera : Nat
  deriving DecidableEq, Repr

/-- Cuenta fallas por categoría a partir de una lista certificada de fallas. -/
def contarFallas (fs : List (String × String × Falla)) : Nat × Nat × Nat × Nat :=
  fs.foldl (fun acc e =>
    match e.2.2 with
    | .inexistente => (acc.1 + 1, acc.2.1, acc.2.2.1, acc.2.2.2)
    | .derogado => (acc.1, acc.2.1 + 1, acc.2.2.1, acc.2.2.2)
    | .inconstitucional => (acc.1, acc.2.1, acc.2.2.1 + 1, acc.2.2.2)
    | .posicion => (acc.1, acc.2.1, acc.2.2.1, acc.2.2.2 + 1)) (0, 0, 0, 0)

/-- Construye el `ResumenCitas` de un grupo `(esInterna, nRefs, fallasCertificadas)`. -/
def resumenGrupo (esInterna : Bool) (nRefs : Nat) (fs : List (String × String × Falla)) : ResumenCitas :=
  let (inex, der, inc, pos) := contarFallas fs
  let rotas := inex + der + inc + pos
  { totalRefs := nRefs
    internas := if esInterna then nRefs else 0
    externas := if esInterna then 0 else nRefs
    validas := nRefs - rotas
    inexistentes := inex
    derogadas := der
    inconstitucionales := inc
    erroresPosicion := pos
    normasFuera := 0 }

/-- Construye el `ResumenCitas` de un bloque `normaFuera`. -/
def resumenFuera (nFuera : Nat) : ResumenCitas :=
  { totalRefs := nFuera
    internas := 0
    externas := nFuera
    validas := 0
    inexistentes := 0
    derogadas := 0
    inconstitucionales := 0
    erroresPosicion := 0
    normasFuera := nFuera }

def sumarResumenCitas (xs : List ResumenCitas) : ResumenCitas :=
  xs.foldl (fun a b => {
    totalRefs := a.totalRefs + b.totalRefs
    internas := a.internas + b.internas
    externas := a.externas + b.externas
    validas := a.validas + b.validas
    inexistentes := a.inexistentes + b.inexistentes
    derogadas := a.derogadas + b.derogadas
    inconstitucionales := a.inconstitucionales + b.inconstitucionales
    erroresPosicion := a.erroresPosicion + b.erroresPosicion
    normasFuera := a.normasFuera + b.normasFuera
  }) ⟨0, 0, 0, 0, 0, 0, 0, 0, 0⟩

-- ============================================================================
-- 3. Integridad legislativa (numeración, jerarquía Art. 425 y supresiones)
-- ============================================================================

-- 3.1 Numeración (duplicados y saltos de secuencia)

/-- Comprueba que la lista de códigos `num * 1000 + suf` esté ordenada de forma no decreciente. -/
def ordenadaNat : List Nat → Bool
  | a :: b :: r => Nat.ble a b && ordenadaNat (b :: r)
  | _ => true

/-- Códigos repetidos en una lista ordenada, cada uno una sola vez. -/
def duplicadosNat : List Nat → List Nat
  | a :: b :: r =>
    let d := duplicadosNat (b :: r)
    if Nat.beq a b then
      match d with
      | c :: _ => if Nat.beq c a then d else a :: d
      | [] => [a]
    else d
  | _ => []

/-- Tramos `(desde, hasta)` de números principales ausentes después de `previo`. -/
def huecosNat (previo : Nat) : List Nat → List (Nat × Nat)
  | [] => []
  | x :: r =>
    if Nat.beq (x % 1000) 0 then
      let n := x / 1000
      if Nat.ble (previo + 2) n then (previo + 1, n - 1) :: huecosNat n r
      else huecosNat n r
    else huecosNat previo r

/-- Resultado certificado del análisis de una serie de numeración. -/
structure InformeNum where
  ordenada : Bool
  duplicados : List Nat
  huecos : List (Nat × Nat)
  deriving DecidableEq, Repr

/-- Analiza una serie numerada. Con `conHuecos = false` (innumerados) solo verifica orden y duplicados. -/
def analizaNum (conHuecos : Bool) (xs : List Nat) : InformeNum :=
  { ordenada := ordenadaNat xs
    duplicados := duplicadosNat xs
    huecos := if conHuecos then huecosNat 0 xs else [] }

/-- Resumen agregado de series de numeración verificadas. -/
structure ResumenNum where
  series : Nat
  todasOrdenadas : Bool
  seriesConDuplicados : Nat
  totalDuplicados : Nat
  seriesConHuecos : Nat
  totalTramosHuecos : Nat
  deriving DecidableEq, Repr

def resumenDeInformes (xs : List InformeNum) : ResumenNum :=
  xs.foldl (fun acc inf => {
    series := acc.series + 1
    todasOrdenadas := acc.todasOrdenadas && inf.ordenada
    seriesConDuplicados := acc.seriesConDuplicados + (if inf.duplicados.isEmpty then 0 else 1)
    totalDuplicados := acc.totalDuplicados + inf.duplicados.length
    seriesConHuecos := acc.seriesConHuecos + (if inf.huecos.isEmpty then 0 else 1)
    totalTramosHuecos := acc.totalTramosHuecos + inf.huecos.length
  }) ⟨0, true, 0, 0, 0, 0⟩

def sumarResumenNum (xs : List ResumenNum) : ResumenNum :=
  xs.foldl (fun a b => {
    series := a.series + b.series
    todasOrdenadas := a.todasOrdenadas && b.todasOrdenadas
    seriesConDuplicados := a.seriesConDuplicados + b.seriesConDuplicados
    totalDuplicados := a.totalDuplicados + b.totalDuplicados
    seriesConHuecos := a.seriesConHuecos + b.seriesConHuecos
    totalTramosHuecos := a.totalTramosHuecos + b.totalTramosHuecos
  }) ⟨0, true, 0, 0, 0, 0⟩

-- 3.2 Jerarquía constitucional (Arts. 133 y 425 CRE)

/-- Rango normativo relevante para la reserva de ley orgánica (Arts. 133 y 425 CRE). -/
inductive Rango where
  | constitucion
  | organica
  | ordinaria
  | decretoLey
  | inferior
  deriving DecidableEq, Repr

/-- Registro de una reforma detectada sobre una norma del corpus. -/
structure Reforma where
  reformadora : Nat
  rangoReformadora : Rango
  reformada : Nat
  rangoReformada : Rango
  /-- Fecha AAAAMMDD; 0 si no consta. -/
  fecha : Nat
  decretoLey : Bool
  deriving DecidableEq, Repr

/-- La reserva de ley orgánica rige en Ecuador desde la Constitución de 1998 (11-08-1998). -/
def previaALaReserva (r : Reforma) : Bool :=
  !Nat.beq r.fecha 0 && !Nat.ble 19980811 r.fecha

/-- Conflicto de rango: una norma no orgánica ni constitucional reforma una orgánica tras 1998-08-11. -/
def rangoInferior (r : Reforma) : Bool :=
  decide (r.rangoReformada = Rango.organica) &&
  decide (r.rangoReformadora ≠ Rango.organica ∧ r.rangoReformadora ≠ Rango.constitucion) &&
  !previaALaReserva r

/-- Conflicto por decreto-ley (Arts. 140/148 CRE): un decreto-ley reforma una norma orgánica. -/
def porDecretoLey (r : Reforma) : Bool :=
  r.decretoLey && decide (r.rangoReformada = Rango.organica)

/-- Inserta un par en una lista solo si no está ya presente. -/
def insertarSinDup (x : Nat × Nat) (xs : List (Nat × Nat)) : List (Nat × Nat) :=
  if xs.contains x then xs else xs ++ [x]

/-- Pares `(reformadora, reformada)` que satisfacen el predicado `p`, sin duplicados. -/
def paresReforma (p : Reforma → Bool) (rs : List Reforma) : List (Nat × Nat) :=
  rs.foldl (fun acc r => if p r then insertarSinDup (r.reformadora, r.reformada) acc else acc) []

-- 3.3 Remisiones a normas derogadas e instituciones suprimidas

/-- Mención clasificada en texto activo a una norma derogada/suprimida del catálogo curado. -/
structure MencionNormaSup where
  normaIdx : Nat
  suprimidaIdx : Nat
  enClausulaDerogatoria : Bool
  deriving DecidableEq, Repr

structure ResumenNormasSup where
  totalMenciones : Nat
  enTextoNormativo : Nat
  enClausulasDerogatorias : Nat
  normasDistintasAfectadas : Nat
  deriving DecidableEq, Repr

/-- Cuenta valores `Nat` distintos en una lista. -/
def contarDistintosNat (xs : List Nat) : Nat :=
  (xs.foldl (fun acc x => if acc.contains x then acc else x :: acc) []).length

def analizaNormasSup (ms : List MencionNormaSup) : ResumenNormasSup :=
  let normativas := ms.filter (fun m => !m.enClausulaDerogatoria)
  let derog := ms.filter (fun m => m.enClausulaDerogatoria)
  { totalMenciones := ms.length
    enTextoNormativo := normativas.length
    enClausulasDerogatorias := derog.length
    normasDistintasAfectadas := contarDistintosNat (normativas.map (·.normaIdx)) }

/-- Conteo determinista de menciones a una institución suprimida en una norma vigente. -/
structure MencionInstSup where
  normaIdx : Nat
  instIdx : Nat
  normativas : Nat
  historicas : Nat
  deriving DecidableEq, Repr

structure ResumenInstSup where
  registros : Nat
  mencionesNormativas : Nat
  mencionesHistoricas : Nat
  normasAfectadas : Nat
  institucionesHalladas : Nat
  deriving DecidableEq, Repr

def analizaInstSup (ms : List MencionInstSup) : ResumenInstSup :=
  let activas := ms.filter (fun m => Nat.ble 1 m.normativas)
  { registros := ms.length
    mencionesNormativas := ms.foldl (fun acc m => acc + m.normativas) 0
    mencionesHistoricas := ms.foldl (fun acc m => acc + m.historicas) 0
    normasAfectadas := contarDistintosNat (activas.map (·.normaIdx))
    institucionesHalladas := contarDistintosNat (activas.map (·.instIdx)) }

end LeyesEc
