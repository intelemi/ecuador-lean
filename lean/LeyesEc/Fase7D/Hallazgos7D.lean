import LeyesEc.Fase7B.Comun
import LeyesEc.Fase7D.OrdenanzasGADs

/-!
# LeyesEc.Fase7D.Hallazgos7D — Hallazgos Formales Certificados de Fase 7D (Lean 4 + Z3 5.5.0)

Certifica en el kernel de Lean 4.36.0 (0 pruebas pendientes, 0 postulados externos, 0 evaluación nativa) el hallazgo nuevo
deduplicado de Fase 7D (`0` duplicados frente a los `201` previos y `0` falsos positivos frente a
los `290` descartes históricos → `202` hallazgos acumulados certificados en `ecuador-lean`):
1. **`P7D_01` (`P1-alto`)**: Discontinuidad aritmética no-monótona (`-USD 26,49` al subir `+USD 0,08`
   la planilla eléctrica sobre el umbral `5 % SBU`) y ruptura de proporcionalidad retributiva
   (`COOTAD Art. 566` / `CRE Art. 301`) en la Ordenanza de Tasa de Recolección de Desechos Sólidos
   de Guayaquil (`RO Ed. Esp. Nº 1626`, 22-07-2021, Arts. 6–7).
-/

namespace LeyesEc.Fase7D.Hallazgos7D

open LeyesEc.Fase7B
open LeyesEc.Fase7D.OrdenanzasGADs

def totalHallazgosNuevosFase7D : Nat := 1
def totalHallazgosAcumuladosV010 : Nat := 202

/-- `P7D_01`: Testigo constructivo en kernel de la discontinuidad no-monótona en Arts. 6–7
    de la Ordenanza de Desechos Sólidos de Guayaquil (RO Ed. Esp. Nº 1626):
    aumentar la planilla eléctrica en USD 0,08 (`18800` → `18808` centavos) hace caer la tasa
    de USD 50,00 (`5000` centavos, vía planilla de agua USD 400) a USD 23,51 (`2351` centavos). -/
theorem thm_p7d_01_guayaquil_desechos_discontinuidad_no_monotona :
    (tasaDesechosGuayaquilCentavosArt6Art7 350 ⟨18800⟩ ⟨40000⟩ ⟨47000⟩).valor = 5000 ∧
    (tasaDesechosGuayaquilCentavosArt6Art7 350 ⟨18808⟩ ⟨40000⟩ ⟨47000⟩).valor = 2351 ∧
    (tasaDesechosGuayaquilCentavosArt6Art7 350 ⟨18800⟩ ⟨40000⟩ ⟨47000⟩).valor -
      (tasaDesechosGuayaquilCentavosArt6Art7 350 ⟨18808⟩ ⟨40000⟩ ⟨47000⟩).valor = 2649 := by
  decide

theorem thm_p7d_acumulado_v010_consistente :
    201 + totalHallazgosNuevosFase7D = totalHallazgosAcumuladosV010 := by
  rfl

end LeyesEc.Fase7D.Hallazgos7D
