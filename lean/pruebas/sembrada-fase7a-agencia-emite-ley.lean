import LeyesEc.Instituciones

open LeyesEc.Jerarquia
open LeyesEc.Instituciones

theorem falso_agencia_emite_ley :
    puedeEmitirPeldano .entidadAdscritaAgencia .leyOrdinaria = true := by
  decide +kernel
