-- Generado por scripts/generar_lean_reglas.py desde reglas/ (sha256 corpus: 2f1dd56f5159, reglas: 40a518956582). No editar a mano.

import LeyesEc.Reglas.Base
import LeyesEc.Reglas.Catalogo
import LeyesEc.Reglas.Conflictos
import LeyesEc.Reglas.Frontera.F000
import LeyesEc.Reglas.Frontera.F001
import LeyesEc.Reglas.Frontera.F002
import LeyesEc.Reglas.Frontera.F003
import LeyesEc.Reglas.Frontera.F004
import LeyesEc.Reglas.Frontera.F005
import LeyesEc.Reglas.Frontera.F006
import LeyesEc.Reglas.Frontera.F007
import LeyesEc.Reglas.Frontera.F008
import LeyesEc.Reglas.Frontera.F009
import LeyesEc.Reglas.Frontera.F010
import LeyesEc.Reglas.Frontera.F011
import LeyesEc.Reglas.Frontera.F012
import LeyesEc.Reglas.Frontera.F013
import LeyesEc.Reglas.Frontera.F014
import LeyesEc.Reglas.Frontera.F015
import LeyesEc.Reglas.Frontera.F016
import LeyesEc.Reglas.Frontera.F017
import LeyesEc.Reglas.Frontera.F018
import LeyesEc.Reglas.Frontera.F019
import LeyesEc.Reglas.Frontera.F020
import LeyesEc.Reglas.Frontera.F021
import LeyesEc.Reglas.Frontera.F022

namespace LeyesEc.Reglas
open LeyesEc.Reglas.Conflictos

noncomputable def resumenFronteraGlobal : ResumenFrontera :=
  sumarResumenFrontera [Frontera.F000.resumenF000, Frontera.F001.resumenF001, Frontera.F002.resumenF002, Frontera.F003.resumenF003, Frontera.F004.resumenF004, Frontera.F005.resumenF005, Frontera.F006.resumenF006, Frontera.F007.resumenF007, Frontera.F008.resumenF008, Frontera.F009.resumenF009, Frontera.F010.resumenF010, Frontera.F011.resumenF011, Frontera.F012.resumenF012, Frontera.F013.resumenF013, Frontera.F014.resumenF014, Frontera.F015.resumenF015, Frontera.F016.resumenF016, Frontera.F017.resumenF017, Frontera.F018.resumenF018, Frontera.F019.resumenF019, Frontera.F020.resumenF020, Frontera.F021.resumenF021, Frontera.F022.resumenF022]

theorem reglas_frontera_resumen_total : resumenFronteraGlobal = {
    reglas := 11063, puntos := 35787, conExcluye := 4 } := by
  unfold resumenFronteraGlobal
  rw [Frontera.F000.frontera_F000_resumen, Frontera.F001.frontera_F001_resumen, Frontera.F002.frontera_F002_resumen, Frontera.F003.frontera_F003_resumen, Frontera.F004.frontera_F004_resumen, Frontera.F005.frontera_F005_resumen, Frontera.F006.frontera_F006_resumen, Frontera.F007.frontera_F007_resumen, Frontera.F008.frontera_F008_resumen, Frontera.F009.frontera_F009_resumen, Frontera.F010.frontera_F010_resumen, Frontera.F011.frontera_F011_resumen, Frontera.F012.frontera_F012_resumen, Frontera.F013.frontera_F013_resumen, Frontera.F014.frontera_F014_resumen, Frontera.F015.frontera_F015_resumen, Frontera.F016.frontera_F016_resumen, Frontera.F017.frontera_F017_resumen, Frontera.F018.frontera_F018_resumen, Frontera.F019.frontera_F019_resumen, Frontera.F020.frontera_F020_resumen, Frontera.F021.frontera_F021_resumen, Frontera.F022.frontera_F022_resumen]
  decide +kernel

theorem reglas_frontera_todas_ok : casosOk Frontera.F000.casosF000 = true ∧ casosOk Frontera.F001.casosF001 = true ∧ casosOk Frontera.F002.casosF002 = true ∧ casosOk Frontera.F003.casosF003 = true ∧ casosOk Frontera.F004.casosF004 = true ∧ casosOk Frontera.F005.casosF005 = true ∧ casosOk Frontera.F006.casosF006 = true ∧ casosOk Frontera.F007.casosF007 = true ∧ casosOk Frontera.F008.casosF008 = true ∧ casosOk Frontera.F009.casosF009 = true ∧ casosOk Frontera.F010.casosF010 = true ∧ casosOk Frontera.F011.casosF011 = true ∧ casosOk Frontera.F012.casosF012 = true ∧ casosOk Frontera.F013.casosF013 = true ∧ casosOk Frontera.F014.casosF014 = true ∧ casosOk Frontera.F015.casosF015 = true ∧ casosOk Frontera.F016.casosF016 = true ∧ casosOk Frontera.F017.casosF017 = true ∧ casosOk Frontera.F018.casosF018 = true ∧ casosOk Frontera.F019.casosF019 = true ∧ casosOk Frontera.F020.casosF020 = true ∧ casosOk Frontera.F021.casosF021 = true ∧ casosOk Frontera.F022.casosF022 = true :=
  And.intro Frontera.F000.frontera_F000_ok (And.intro Frontera.F001.frontera_F001_ok (And.intro Frontera.F002.frontera_F002_ok (And.intro Frontera.F003.frontera_F003_ok (And.intro Frontera.F004.frontera_F004_ok (And.intro Frontera.F005.frontera_F005_ok (And.intro Frontera.F006.frontera_F006_ok (And.intro Frontera.F007.frontera_F007_ok (And.intro Frontera.F008.frontera_F008_ok (And.intro Frontera.F009.frontera_F009_ok (And.intro Frontera.F010.frontera_F010_ok (And.intro Frontera.F011.frontera_F011_ok (And.intro Frontera.F012.frontera_F012_ok (And.intro Frontera.F013.frontera_F013_ok (And.intro Frontera.F014.frontera_F014_ok (And.intro Frontera.F015.frontera_F015_ok (And.intro Frontera.F016.frontera_F016_ok (And.intro Frontera.F017.frontera_F017_ok (And.intro Frontera.F018.frontera_F018_ok (And.intro Frontera.F019.frontera_F019_ok (And.intro Frontera.F020.frontera_F020_ok (And.intro Frontera.F021.frontera_F021_ok (Frontera.F022.frontera_F022_ok))))))))))))))))))))))

theorem reglas_frontera_iguala_cuantitativas : resumenFronteraGlobal.reglas = resumenIndiceReglas.cuantitativas := by
  rw [reglas_frontera_resumen_total, reglas_indice_resumen_exacto]

end LeyesEc.Reglas
