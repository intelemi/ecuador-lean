import LeyesEc.Instituciones

open LeyesEc.Jerarquia
open LeyesEc.Instituciones

theorem falso_empresa_publica_emite_ordenanza :
    puedeEmitirPeldano .empresaPublicaGAD .ordenanza = true := by
  decide +kernel
