import LeyesEc.Jerarquia

open LeyesEc.Jerarquia

theorem falso_bitemporal_invertido_valido :
    intervaloBitemporalValido {
      validezDesde := 20250101,
      validezHasta := some 20200101,
      conocidoDesde := 20261215,
      conocidoHasta := none,
      fuenteConocimiento := "registro-oficial"
    } = true := by
  decide +kernel
