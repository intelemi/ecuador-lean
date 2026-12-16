import LeyesEc.Fase7D
import LeyesEc.Fase7B.AuditoriaL4

open LeyesEc.Fase7B.AuditoriaL4
open LeyesEc.Fase7D.OrdenanzasGADs
open LeyesEc.Fase7D.NormativaSecundaria
open LeyesEc.Fase7D.Hallazgos7D

theorem control_fase7d_l4_cero_deuda_p1_p4 :
    particionL4Consistente auditoria2148L4 = true ∧
    auditoria2148L4.deudaTecnicaPendienteP3NivelAGranular = 0 ∧
    auditoria2148L4.deudaTecnicaPendienteP4Fase7D = 0 ∧
    articulosSoloL4Despues7B auditoria2148L4 = 223 := by
  decide

theorem control_fase7d_gads_y_secundaria :
    ordenanzaGADCompatibleCRE .municipalOMetropolitano .impuestoNuevo true = false ∧
    ordenanzaGADCompatibleCRE .provincial .usoYGestionSueloUrbano true = false ∧
    ordenanzaGADCompatibleCRE .municipalOMetropolitano .usoYGestionSueloUrbano true = true ∧
    resolucionSRIActualizacionValida ⟨12208⟩ ⟨3700⟩ true = true ∧
    resolucionIESSPensionValidaPostCC1618 .formulaRegresivaCD554ExpulsadaCC false = false ∧
    resolucionSERCOPCompatibleLOSNCP ⟨1000000⟩ ⟨800⟩ ⟨1500⟩ = true ∧
    acuerdoMDTEscalaCompatibleLOSEP ⟨507199⟩ false = true := by
  decide
