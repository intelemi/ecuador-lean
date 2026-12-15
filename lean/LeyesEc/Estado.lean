import LeyesEc.Instituciones
import LeyesEc.Estado.GrafoEstatal
import LeyesEc.Estado.PilotoSantoDomingo

/-!
# LeyesEc.Estado — Pilar 2 de Gobierno Completo (`Estado/`)

Namespace canónico del Pilar 2 de `intelemi/ecuador-lean` (`0.1.0-dev`).
Expone la interfaz del **grafo tipado bitemporal de 7 relaciones** del Sector
Público ecuatoriano (`adscripcion`, `competencia`, `delegacion`, `control`,
`coordinacion`, `jurisdiccion`, `sucesion`), verificando propiedades
bitemporales y estructurales del Estado y del piloto territorial Santo Domingo.
-/

namespace LeyesEc.Estado

open LeyesEc.Jerarquia
open LeyesEc.Instituciones

/-- Verifica si existe una arista exacta `(origen, destino, relacion)` activa bitemporalmente
    en `(fechaValidez, fechaConocimiento)`. -/
def existeRelacionActivaEn (origen destino : String) (rel : TipoRelacionEstatal)
    (fechaValidez fechaConocimiento : Nat) : Bool :=
  relacionesEstatales.any fun r =>
    r.origen == origen &&
    r.destino == destino &&
    r.relacion == rel &&
    activoBitemporalEn r.bitemporal fechaValidez fechaConocimiento

/-- Verifica que una institución está jurídicamente vigente y conocida en `(fechaValidez, fechaConocimiento)`. -/
def institucionActivaEn (id : String) (fechaValidez fechaConocimiento : Nat) : Bool :=
  match buscarInstitucion id with
  | some inst =>
    inst.estadoSubrogacion == .vigenteActiva &&
    activoBitemporalEn inst.bitemporal fechaValidez fechaConocimiento
  | none => false

theorem estado_grafo_7_relaciones_no_es_arbol_plano :
    todosLosTiposRelacionEstatal.length = 7 ∧
    todasLas7RelacionesPresentes relacionesEstatales = true ∧
    existeRelacionActivaEn "gad-provincial-santo-domingo-tsachilas" "gad-municipal-santo-domingo" .coordinacion 20261215 20261215 = true ∧
    existeRelacionActivaEn "gad-municipal-santo-domingo" "gad-provincial-santo-domingo-tsachilas" .jurisdiccion 20261215 20261215 = true ∧
    existeRelacionActivaEn "gad-municipal-santo-domingo" "ep-emapa-sd" .delegacion 20261215 20261215 = true ∧
    existeRelacionActivaEn "cge" "gad-municipal-santo-domingo" .control 20261215 20261215 = true := by
  decide +kernel

theorem estado_bitemporal_santo_domingo_activo_e_inecel_extinto :
    institucionActivaEn "gad-municipal-santo-domingo" 20261215 20261215 = true ∧
    institucionActivaEn "gad-provincial-santo-domingo-tsachilas" 20261215 20261215 = true ∧
    institucionActivaEn "extinta-inecel" 20261215 20261215 = false := by
  decide +kernel

theorem estado_vicepresidencia_por_delegacion_art149_y_justicia_indigena_jurisdiccion :
    existeRelacionActivaEn "presidencia-republica" "vicepresidencia-republica" .delegacion 20261215 20261215 = true ∧
    existeRelacionActivaEn "justicia-indigena" "corte-constitucional" .jurisdiccion 20261215 20261215 = true ∧
    existeRelacionActivaEn "extinta-supertel" "arcotel" .sucesion 20261215 20261215 = true := by
  decide +kernel

end LeyesEc.Estado
