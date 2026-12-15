-- Generado por scripts/generar_lean.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159). No editar a mano.

import LeyesEc.Basic

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Integridad
open LeyesEc

-- constitucion-de-la-republica-del-ecuador · articulo
noncomputable def n123 : List Nat := [1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000, 10000, 11000, 12000, 13000, 14000, 15000, 16000, 17000, 18000, 19000, 20000, 21000, 22000, 23000, 24000, 25000, 26000, 27000, 28000, 29000, 30000, 31000, 32000, 33000, 34000, 35000, 36000, 37000, 38000, 39000, 40000, 41000, 42000, 43000, 44000, 45000, 46000, 47000, 48000, 49000, 50000, 51000, 52000, 53000, 54000, 55000, 56000, 57000, 58000, 59000, 60000, 61000, 62000, 63000, 64000, 65000, 66000, 67000, 68000, 69000, 70000, 71000, 72000, 73000, 74000, 75000, 76000, 77000, 78000, 79000, 80000, 81000, 82000, 83000, 84000, 85000, 86000, 87000, 88000, 89000, 90000, 91000, 92000, 93000, 94000, 95000, 96000, 97000, 98000, 99000, 100000, 101000, 102000, 103000, 104000, 105000, 106000, 107000, 108000, 109000, 110000, 111000, 112000, 113000, 114000, 115000, 116000, 117000, 118000, 119000, 120000, 121000, 122000, 123000, 124000, 125000, 126000, 127000, 128000, 129000, 130000, 131000, 132000, 133000, 134000, 135000, 136000, 137000, 138000, 139000, 140000, 141000, 142000, 143000, 144000, 145000, 146000, 147000, 148000, 149000, 150000, 151000, 152000, 153000, 154000, 155000, 156000, 157000, 158000, 159000, 160000, 161000, 162000, 163000, 164000, 165000, 166000, 167000, 168000, 169000, 170000, 171000, 172000, 173000, 174000, 175000, 176000, 177000, 178000, 179000, 180000, 181000, 182000, 183000, 184000, 185000, 186000, 187000, 188000, 189000, 190000, 191000, 192000, 193000, 194000, 195000, 196000, 197000, 198000, 199000, 200000, 201000, 202000, 203000, 204000, 205000, 206000, 207000, 208000, 209000, 210000, 211000, 212000, 213000, 214000, 215000, 216000, 217000, 218000, 219000, 220000, 221000, 222000, 223000, 224000, 225000, 226000, 227000, 228000, 229000, 230000, 231000, 232000, 233000, 234000, 235000, 236000, 237000, 238000, 239000, 240000, 241000, 242000, 243000, 244000, 245000, 246000, 247000, 248000, 249000, 250000, 251000, 252000, 253000, 254000, 255000, 256000, 257000, 258000, 259000, 260000, 261000, 262000, 263000, 264000, 265000, 266000, 267000, 268000, 269000, 270000, 271000, 272000, 273000, 274000, 275000, 276000, 277000, 278000, 279000, 280000, 281000, 282000, 283000, 284000, 285000, 286000, 287000, 288000, 289000, 290000, 291000, 292000, 293000, 294000, 295000, 296000, 297000, 298000, 299000, 300000, 301000, 302000, 303000, 304000, 305000, 306000, 307000, 308000, 309000, 310000, 311000, 312000, 313000, 314000, 315000, 316000, 317000, 318000, 319000, 320000, 321000, 322000, 323000, 324000, 325000, 326000, 327000, 328000, 329000, 330000, 331000, 332000, 333000, 334000, 335000, 336000, 337000, 338000, 339000, 340000, 341000, 342000, 343000, 344000, 345000, 346000, 347000, 348000, 349000, 350000, 351000, 352000, 353000, 354000, 355000, 356000, 357000, 358000, 359000, 360000, 361000, 362000, 363000, 364000, 365000, 366000, 367000, 368000, 369000, 370000, 371000, 372000, 373000, 374000, 375000, 376000, 377000, 378000, 379000, 380000, 381000, 382000, 383000, 384000, 385000, 386000, 387000, 388000, 389000, 390000, 391000, 392000, 393000, 394000, 395000, 396000, 397000, 398000, 399000, 400000, 401000, 402000, 403000, 404000, 405000, 406000, 407000, 408000, 409000, 410000, 411000, 412000, 413000, 414000, 415000, 416000, 417000, 418000, 419000, 420000, 421000, 422000, 423000, 424000, 425000, 426000, 427000, 428000, 429000, 430000, 431000, 432000, 433000, 434000, 435000, 436000, 437000, 438000, 439000, 440000, 441000, 442000, 443000, 444000]
noncomputable def espN123 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num123 : analizaNum true n123 = espN123 := by
  decide +kernel

-- constitucion-de-la-republica-del-ecuador · disposicion-derogatoria
noncomputable def n124 : List Nat := [1000]
noncomputable def espN124 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num124 : analizaNum true n124 = espN124 := by
  decide +kernel

-- constitucion-de-la-republica-del-ecuador · disposicion-final
noncomputable def n125 : List Nat := [1000]
noncomputable def espN125 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num125 : analizaNum true n125 = espN125 := by
  decide +kernel

-- constitucion-de-la-republica-del-ecuador · disposicion-general
noncomputable def n126 : List Nat := [1000, 2000, 3000]
noncomputable def espN126 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num126 : analizaNum true n126 = espN126 := by
  decide +kernel

-- constitucion-de-la-republica-del-ecuador · disposicion-transitoria
noncomputable def n127 : List Nat := [1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000, 10000, 11000, 12000, 13000, 14000, 15000, 16000, 17000, 19000, 20000, 21000, 22000, 23000, 24000, 25000, 26000, 27000, 29000, 30000]
noncomputable def espN127 : InformeNum := { ordenada := true, duplicados := [], huecos := [(18, 18), (28, 28)] }
theorem num127 : analizaNum true n127 = espN127 := by
  decide +kernel

-- constitucion-de-la-republica-del-ecuador · regimen-de-transicion · articulo
noncomputable def n128 : List Nat := [1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000, 10000, 11000, 12000, 13000, 14000, 15000, 16000, 17000, 18000, 19000, 20000, 21000, 22000, 23000, 24000, 25000, 26000, 27000, 28000, 29000, 30000]
noncomputable def espN128 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num128 : analizaNum true n128 = espN128 := by
  decide +kernel

-- creacion-del-canton-archidona · articulo
noncomputable def n129 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN129 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num129 : analizaNum true n129 = espN129 := by
  decide +kernel

-- creacion-del-canton-archidona · disposicion-final
noncomputable def n130 : List Nat := [1000]
noncomputable def espN130 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num130 : analizaNum true n130 = espN130 := by
  decide +kernel

-- creacion-del-canton-archidona · disposicion-transitoria
noncomputable def n131 : List Nat := [1000]
noncomputable def espN131 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num131 : analizaNum true n131 = espN131 := by
  decide +kernel

-- creacion-del-canton-atahualpa · articulo
noncomputable def n132 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN132 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num132 : analizaNum true n132 = espN132 := by
  decide +kernel

-- creacion-del-canton-atahualpa · disposicion-final
noncomputable def n133 : List Nat := [1000]
noncomputable def espN133 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num133 : analizaNum true n133 = espN133 := by
  decide +kernel

-- creacion-del-canton-atahualpa · disposicion-transitoria
noncomputable def n134 : List Nat := [1000]
noncomputable def espN134 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num134 : analizaNum true n134 = espN134 := by
  decide +kernel

-- creacion-del-canton-catamayo · articulo
noncomputable def n135 : List Nat := [1000, 2000, 3000]
noncomputable def espN135 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num135 : analizaNum true n135 = espN135 := by
  decide +kernel

-- creacion-del-canton-catamayo · disposicion-final
noncomputable def n136 : List Nat := [1000]
noncomputable def espN136 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num136 : analizaNum true n136 = espN136 := by
  decide +kernel

-- creacion-del-canton-catamayo · disposicion-transitoria
noncomputable def n137 : List Nat := [1000, 2000]
noncomputable def espN137 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num137 : analizaNum true n137 = espN137 := by
  decide +kernel

-- creacion-del-canton-echeandia-lccechandia · articulo
noncomputable def n138 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN138 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num138 : analizaNum true n138 = espN138 := by
  decide +kernel

-- creacion-del-canton-echeandia-lccechandia · disposicion-final
noncomputable def n139 : List Nat := [1000]
noncomputable def espN139 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num139 : analizaNum true n139 = espN139 := by
  decide +kernel

-- creacion-del-canton-echeandia-lccechandia · disposicion-transitoria
noncomputable def n140 : List Nat := [1000]
noncomputable def espN140 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num140 : analizaNum true n140 = espN140 := by
  decide +kernel

-- creacion-del-canton-el-triunfo · articulo
noncomputable def n141 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN141 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num141 : analizaNum true n141 = espN141 := by
  decide +kernel

-- creacion-del-canton-el-triunfo · disposicion-transitoria
noncomputable def n142 : List Nat := [1000, 2000]
noncomputable def espN142 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num142 : analizaNum true n142 = espN142 := by
  decide +kernel

-- creacion-del-canton-huaquillas · articulo
noncomputable def n143 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN143 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num143 : analizaNum true n143 = espN143 := by
  decide +kernel

-- creacion-del-canton-huaquillas · disposicion-transitoria
noncomputable def n144 : List Nat := [1000]
noncomputable def espN144 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num144 : analizaNum true n144 = espN144 := by
  decide +kernel

-- creacion-del-canton-la-troncal · articulo
noncomputable def n145 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN145 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num145 : analizaNum true n145 = espN145 := by
  decide +kernel

-- creacion-del-canton-la-troncal · disposicion-final
noncomputable def n146 : List Nat := [1000]
noncomputable def espN146 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num146 : analizaNum true n146 = espN146 := by
  decide +kernel

-- creacion-del-canton-la-troncal · disposicion-transitoria
noncomputable def n147 : List Nat := [1000, 2000]
noncomputable def espN147 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num147 : analizaNum true n147 = espN147 := by
  decide +kernel

-- creacion-del-canton-mira · articulo
noncomputable def n148 : List Nat := [1000, 2000, 3000, 4000, 5000]
noncomputable def espN148 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num148 : analizaNum true n148 = espN148 := by
  decide +kernel

-- creacion-del-canton-montalvo · articulo
noncomputable def n149 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN149 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num149 : analizaNum true n149 = espN149 := by
  decide +kernel

-- creacion-del-canton-montalvo · disposicion-final
noncomputable def n150 : List Nat := [1000]
noncomputable def espN150 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num150 : analizaNum true n150 = espN150 := by
  decide +kernel

-- creacion-del-canton-montalvo · disposicion-transitoria
noncomputable def n151 : List Nat := [1000]
noncomputable def espN151 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num151 : analizaNum true n151 = espN151 := by
  decide +kernel

-- creacion-del-canton-pedro-carbo · articulo
noncomputable def n152 : List Nat := [1000, 2000, 3000]
noncomputable def espN152 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num152 : analizaNum true n152 = espN152 := by
  decide +kernel

-- creacion-del-canton-pedro-carbo · disposicion-final
noncomputable def n153 : List Nat := [1000]
noncomputable def espN153 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num153 : analizaNum true n153 = espN153 := by
  decide +kernel

-- creacion-del-canton-pedro-carbo · disposicion-transitoria
noncomputable def n154 : List Nat := [1000]
noncomputable def espN154 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num154 : analizaNum true n154 = espN154 := by
  decide +kernel

-- creacion-del-canton-tosagua · articulo
noncomputable def n155 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN155 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num155 : analizaNum true n155 = espN155 := by
  decide +kernel

-- creacion-del-canton-tosagua · disposicion-final
noncomputable def n156 : List Nat := [1000]
noncomputable def espN156 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num156 : analizaNum true n156 = espN156 := by
  decide +kernel

-- creacion-del-canton-tosagua · disposicion-transitoria
noncomputable def n157 : List Nat := [1000]
noncomputable def espN157 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num157 : analizaNum true n157 = espN157 := by
  decide +kernel

-- creacion-del-canton-yantzaza · articulo
noncomputable def n158 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN158 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num158 : analizaNum true n158 = espN158 := by
  decide +kernel

-- creacion-del-canton-yantzaza · disposicion-transitoria
noncomputable def n159 : List Nat := [1000, 2000]
noncomputable def espN159 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num159 : analizaNum true n159 = espN159 := by
  decide +kernel

-- declarase-obligatoria-para-todo-el-pais-la-yodizacion-de-la-sal-p · articulo
noncomputable def n160 : List Nat := [1000, 2000, 3000, 4000, 5000]
noncomputable def espN160 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num160 : analizaNum true n160 = espN160 := by
  decide +kernel

-- decreto-ley-de-urgencia-economica-de-creacion-del-impuesto-redimi · articulo
noncomputable def n161 : List Nat := [1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000, 10000, 11000, 12000, 13000]
noncomputable def espN161 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num161 : analizaNum true n161 = espN161 := by
  decide +kernel

-- decreto-ley-de-urgencia-economica-de-creacion-del-impuesto-redimi · disposicion-final
noncomputable def n162 : List Nat := [1000]
noncomputable def espN162 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num162 : analizaNum true n162 = espN162 := by
  decide +kernel

-- decreto-ley-de-urgencia-economica-de-creacion-del-impuesto-redimi · disposicion-transitoria
noncomputable def n163 : List Nat := [1000, 2000]
noncomputable def espN163 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num163 : analizaNum true n163 = espN163 := by
  decide +kernel

-- ley-constitutiva-de-la-direccion-de-industria-aeronautica-de-la-f · articulo
noncomputable def n164 : List Nat := [1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000, 10000, 11000, 12000, 13000, 14000, 15000]
noncomputable def espN164 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num164 : analizaNum true n164 = espN164 := by
  decide +kernel

-- ley-constitutiva-de-la-direccion-de-industria-aeronautica-de-la-f · disposicion-final
noncomputable def n165 : List Nat := [1000]
noncomputable def espN165 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num165 : analizaNum true n165 = espN165 := by
  decide +kernel

-- ley-constitutiva-del-instituto-nacional-de-investigaciones-agrope · articulo
noncomputable def n166 : List Nat := [1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000, 10000, 11000, 12000, 13000, 14000, 15000]
noncomputable def espN166 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num166 : analizaNum true n166 = espN166 := by
  decide +kernel

-- ley-constitutiva-del-instituto-nacional-de-investigaciones-agrope · disposicion-final
noncomputable def n167 : List Nat := [1000, 2000]
noncomputable def espN167 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num167 : analizaNum true n167 = espN167 := by
  decide +kernel

-- ley-de-amparo-laboral-de-la-mujer · articulo
noncomputable def n168 : List Nat := [1000, 2000, 3000, 4000, 5000]
noncomputable def espN168 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num168 : analizaNum true n168 = espN168 := by
  decide +kernel

-- ley-de-amparo-laboral-de-la-mujer · disposicion-final
noncomputable def n169 : List Nat := [1000]
noncomputable def espN169 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num169 : analizaNum true n169 = espN169 := by
  decide +kernel

-- ley-de-aprovisionamiento-y-utilizacion-de-sangre-y-sus-derivados · articulo
noncomputable def n170 : List Nat := [1000, 2000]
noncomputable def espN170 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num170 : analizaNum true n170 = espN170 := by
  decide +kernel

-- ley-de-aprovisionamiento-y-utilizacion-de-sangre-y-sus-derivados · disposicion-final
noncomputable def n171 : List Nat := [1000]
noncomputable def espN171 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num171 : analizaNum true n171 = espN171 := by
  decide +kernel

-- ley-de-arbitraje-y-mediacion · articulo
noncomputable def n172 : List Nat := [1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000, 10000, 11000, 12000, 13000, 14000, 15000, 16000, 17000, 18000, 19000, 20000, 21000, 22000, 23000, 24000, 25000, 26000, 27000, 28000, 29000, 30000, 31000, 32000, 33000, 34000, 35000, 36000, 37000, 38000, 39000, 40000, 41000, 42000, 43000, 44000, 45000, 46000, 47000, 48000, 49000, 50000, 51000, 52000, 53000, 54000, 55000, 56000, 57000, 58000, 59000, 60000, 61000, 62000, 63000, 64000]
noncomputable def espN172 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num172 : analizaNum true n172 = espN172 := by
  decide +kernel

-- ley-de-arbitraje-y-mediacion · disposicion-derogatoria
noncomputable def n173 : List Nat := [1000, 2000]
noncomputable def espN173 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num173 : analizaNum true n173 = espN173 := by
  decide +kernel

-- ley-de-arbitraje-y-mediacion · disposicion-final
noncomputable def n174 : List Nat := [1000]
noncomputable def espN174 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num174 : analizaNum true n174 = espN174 := by
  decide +kernel

-- ley-de-armas-municiones-explosivos-y-materiales-relacionados · articulo
noncomputable def n175 : List Nat := [1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000, 10000, 11000, 12000, 13000, 14000, 15000, 16000, 17000, 18000, 19000, 20000, 21000, 22000, 23000, 24000, 25000, 26000, 27000, 28000, 29000, 30000, 31000, 32000, 33000, 34000, 35000, 36000, 37000, 38000, 39000, 40000, 41000, 42000, 43000, 44000, 45000, 46000, 47000, 48000, 49000, 50000, 51000, 52000, 53000, 54000, 55000, 56000, 57000, 58000, 59000, 60000, 61000, 62000, 63000, 64000, 65000, 66000, 67000, 68000, 69000, 70000, 71000, 72000, 73000, 74000, 75000, 76000, 77000, 78000, 79000, 80000, 81000, 82000, 83000, 84000, 85000, 86000, 87000]
noncomputable def espN175 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num175 : analizaNum true n175 = espN175 := by
  decide +kernel

-- ley-de-armas-municiones-explosivos-y-materiales-relacionados · disposicion-derogatoria
noncomputable def n176 : List Nat := [1000, 2000]
noncomputable def espN176 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num176 : analizaNum true n176 = espN176 := by
  decide +kernel

-- ley-de-armas-municiones-explosivos-y-materiales-relacionados · disposicion-final
noncomputable def n177 : List Nat := [1000]
noncomputable def espN177 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num177 : analizaNum true n177 = espN177 := by
  decide +kernel

-- ley-de-armas-municiones-explosivos-y-materiales-relacionados · disposicion-general
noncomputable def n178 : List Nat := [1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000, 10000]
noncomputable def espN178 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num178 : analizaNum true n178 = espN178 := by
  decide +kernel

-- ley-de-armas-municiones-explosivos-y-materiales-relacionados · disposicion-transitoria
noncomputable def n179 : List Nat := [1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000]
noncomputable def espN179 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num179 : analizaNum true n179 = espN179 := by
  decide +kernel

-- ley-de-camaras-de-comercio · articulo
noncomputable def n180 : List Nat := [1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000, 10000, 11000, 12000, 13000, 14000, 15000, 16000, 17000, 18000, 19000, 20000, 21000, 22000, 23000, 24000, 25000, 26000, 27000, 28000, 29000, 30000, 31000, 32000, 33000, 34000, 35000, 36000, 37000, 38000, 39000, 40000, 41000, 42000, 43000, 44000, 45000, 46000, 47000, 48000, 49000, 50000]
noncomputable def espN180 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num180 : analizaNum true n180 = espN180 := by
  decide +kernel

-- ley-de-camaras-de-comercio · disposicion-final
noncomputable def n181 : List Nat := [1000]
noncomputable def espN181 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num181 : analizaNum true n181 = espN181 := by
  decide +kernel

-- ley-de-camaras-de-comercio · disposicion-transitoria
noncomputable def n182 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN182 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num182 : analizaNum true n182 = espN182 := by
  decide +kernel

-- ley-de-camaras-de-mineria-del-ecuador · articulo
noncomputable def n183 : List Nat := [1000, 2000, 3000, 4000, 5000, 6000]
noncomputable def espN183 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num183 : analizaNum true n183 = espN183 := by
  decide +kernel

-- ley-de-camaras-de-mineria-del-ecuador · disposicion-final
noncomputable def n184 : List Nat := [1000]
noncomputable def espN184 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num184 : analizaNum true n184 = espN184 := by
  decide +kernel

-- ley-de-camaras-de-mineria-del-ecuador · disposicion-transitoria
noncomputable def n185 : List Nat := [1000]
noncomputable def espN185 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num185 : analizaNum true n185 = espN185 := by
  decide +kernel

-- ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional · articulo
noncomputable def n186 : List Nat := [1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000, 10000, 11000, 12000, 13000, 14000, 15000, 16000, 17000, 18000, 19000, 20000, 21000, 22000, 23000, 24000, 25000]
noncomputable def espN186 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num186 : analizaNum true n186 = espN186 := by
  decide +kernel

-- ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional · disposicion-final
noncomputable def n187 : List Nat := [1000]
noncomputable def espN187 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num187 : analizaNum true n187 = espN187 := by
  decide +kernel

-- ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional · disposicion-transitoria
noncomputable def n188 : List Nat := [1000, 2000, 3000, 3001]
noncomputable def espN188 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num188 : analizaNum true n188 = espN188 := by
  decide +kernel

-- ley-de-centros-agricolas-camaras-de-agricultura-y-asociaciones-de-productores · articulo
noncomputable def n189 : List Nat := [1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000, 10000, 11000, 12000, 13000, 14000, 15000, 16000, 17000, 18000, 19000, 20000, 21000, 22000, 23000, 24000]
noncomputable def espN189 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num189 : analizaNum true n189 = espN189 := by
  decide +kernel

-- ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos · articulo
noncomputable def n190 : List Nat := [1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000, 10000, 11000, 12000, 12001, 12002, 13000, 14000, 15000, 16000, 17000, 18000, 19000, 20000, 21000, 22000, 23000, 24000, 25000, 26000, 27000, 28000, 29000, 30000, 31000, 32000, 33000, 34000, 35000, 36000, 37000, 38000, 39000, 40000, 41000, 42000, 43000, 44000, 45000, 46000, 47000, 48000, 49000, 50000, 51000, 52000, 53000, 54000, 55000, 56000]
noncomputable def espN190 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num190 : analizaNum true n190 = espN190 := by
  decide +kernel

-- ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos · disposicion-final
noncomputable def n191 : List Nat := [1000]
noncomputable def espN191 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num191 : analizaNum true n191 = espN191 := by
  decide +kernel

-- ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos · disposicion-general
noncomputable def n192 : List Nat := [1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000, 10000]
noncomputable def espN192 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num192 : analizaNum true n192 = espN192 := by
  decide +kernel

-- ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos · disposicion-transitoria
noncomputable def n193 : List Nat := [1000, 2000]
noncomputable def espN193 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num193 : analizaNum true n193 = espN193 := by
  decide +kernel

-- ley-de-companias · articulo
noncomputable def n194 : List Nat := [1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000, 10000, 11000, 12000, 13000, 14000, 15000, 16000, 17000, 17030, 17031, 18000, 19000, 20000, 21000, 22000, 23000, 24000, 25000, 26000, 27000, 28000, 29000, 29001, 29012, 29023, 30000, 31000, 32000, 33000, 34000, 35000, 36000, 37000, 38000, 39000, 40000, 41000, 42000, 43000, 44000, 45000, 46000, 47000, 48000, 49000, 50000, 51000, 52000, 53000, 54000, 55000, 56000, 57000, 58000, 59000, 60000, 61000, 62000, 63000, 64000, 65000, 66000, 67000, 68000, 69000, 70000, 71000, 72000, 73000, 74000, 75000, 76000, 77000, 78000, 79000, 80000, 81000, 82000, 83000, 84000, 85000, 86000, 87000, 88000, 89000, 90000, 91000, 92000, 93000, 94000, 95000, 96000, 97000, 98000, 99000, 100000, 101000, 102000, 103000, 104000, 105000, 106000, 107000, 108000, 108001, 108012, 108023, 108024, 109000, 110000, 111000, 112000, 113000, 113001, 114000, 115000, 116000, 117000, 118000, 119000, 120000, 121000, 122000, 123000, 124000, 125000, 126000, 127000, 128000, 129000, 130000, 131000, 132000, 133000, 134000, 135000, 136000, 137000, 137001, 137012, 138000, 139000, 140000, 141000, 142000, 143000, 144000, 145000, 146000, 146001, 146012, 147000, 148000, 149000, 150000, 151000, 153000, 154000, 155000, 156000, 157000, 158000, 159000, 160000, 161000, 162000, 163000, 164000, 165000, 166000, 167000, 168000, 169000, 170000, 170001, 170012, 170023, 170024, 171000, 172000, 173000, 174000, 175000, 176000, 177000, 178000, 179000, 180000, 181000, 181001, 181012, 181023, 182000, 183000, 183001, 183012, 183023, 184000, 185000, 186000, 187000, 188000, 189000, 190000, 190001, 191000, 192000, 192001, 193000, 194000, 195000, 196000, 197000, 199000, 199001, 199012, 199023, 200000, 201000, 202000, 203000, 204000, 205000, 206000, 207000, 208000, 209000, 210000, 211000, 212000, 213000, 214000, 215000, 215001, 216000, 216001, 216012, 216023, 216024, 216025, 216026, 216027, 217000, 218000, 219000, 220000, 221000, 222000, 223000, 224000, 225000, 226000, 227000, 228000, 229000, 230000, 231000, 232000, 233000, 234000, 235000, 236000, 237000, 238000, 238001, 239000, 240000, 241000, 242000, 243000, 244000, 245000, 246000, 247000, 248000, 249000, 249001, 249012, 249023, 250000, 251000, 252000, 253000, 254000, 255000, 256000, 257000, 258000, 259000, 260000, 261000, 261001, 261012, 261023, 262000, 262001, 262012, 262023, 262024, 262025, 262026, 262027, 262028, 263000, 264000, 265000, 266000, 267000, 268000, 269000, 269001, 270000, 271000, 271001, 271012, 271023, 272000, 272001, 272002, 272003, 272004, 272005, 272006, 272012, 272023, 272024, 272025, 272026, 272027, 272028, 272029, 273000, 274000, 275000, 280000, 284000, 285000, 288000, 289000, 290000, 291000, 292000, 293000, 294000, 295000, 296000, 297000, 298000, 299000, 300000, 301000, 302000, 303000, 304000, 305000, 306000, 307000, 308000, 309000, 310000, 311000, 312000, 313000, 314000, 315000, 316000, 317000, 318000, 319000, 320000, 321000, 322000, 323000, 324000, 325000, 326000, 327000, 328000, 329000, 330000, 331000, 332000, 333000, 333001, 334000, 335000, 336000, 337000, 338000, 339000, 340000, 341000, 342000, 343000, 344000, 344001, 344012, 344023, 344024, 344025, 345000, 345001, 345012, 345023, 345024, 345025, 345026, 345027, 345028, 346000, 347000, 348000, 349000, 350000, 351000, 352000, 353000, 354000, 355000, 356000, 357000, 358000, 359000, 360000, 361000, 362000, 363000, 364000, 365000, 366000, 367000, 368000, 369000, 370000, 371000, 372000, 373000, 374000, 375000, 376000, 377000, 378000, 380000, 381000, 382000, 382030, 382031, 382032, 382033, 382034, 383000, 384000, 385000, 386000, 387000, 388000, 389000, 390000, 391000, 392000, 393000, 394000, 395000, 396000, 397000, 398000, 399000, 400000, 401000, 402000, 403000, 404000, 405000, 406000, 407000, 408000, 409000, 410000, 411000, 412000, 413000, 414000, 414001, 414002, 414003, 414004, 414005, 414006, 414007, 414008, 414009, 414010, 414011, 414012, 414013, 414014, 414015, 414016, 414017, 414018, 414019, 414020, 414021, 414022, 414023, 414024, 414025, 414026, 414027, 414028, 414029, 415000, 415001, 416000, 418000, 419000, 419030, 419031, 419032, 419033, 419034, 419035, 419036, 419037, 419038, 419039, 420000, 421000, 422000, 429000, 429001, 429002, 429003, 429004, 429005, 429006, 429007, 429012, 429023, 429024, 429025, 429026, 429027, 429028, 429029, 430000, 431000, 432000, 433000, 433030, 434000, 435000, 436000, 437000, 438000, 439000, 440000, 441000, 442000, 443000, 444000, 445000, 446000, 447000, 448000, 449000, 450000, 451000, 452000, 453000, 455000, 456000, 457000, 458000, 459000, 460000]
noncomputable def espN194 : InformeNum := { ordenada := true, duplicados := [], huecos := [(152, 152), (198, 198), (276, 279), (281, 283), (286, 287), (379, 379), (417, 417), (423, 428), (454, 454)] }
theorem num194 : analizaNum true n194 = espN194 := by
  decide +kernel

-- ley-de-companias · disposicion-final
noncomputable def n195 : List Nat := [1000]
noncomputable def espN195 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num195 : analizaNum true n195 = espN195 := by
  decide +kernel

-- ley-de-companias · disposicion-general
noncomputable def n196 : List Nat := [1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000, 10000, 11000, 12000, 13000, 14000]
noncomputable def espN196 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num196 : analizaNum true n196 = espN196 := by
  decide +kernel

-- ley-de-companias · disposicion-transitoria
noncomputable def n197 : List Nat := [1000, 2000, 3000, 4000, 5000, 6000]
noncomputable def espN197 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num197 : analizaNum true n197 = espN197 := by
  decide +kernel

-- ley-de-concurso-preventivo · articulo
noncomputable def n198 : List Nat := [1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000, 10000, 11000, 12000, 13000, 14000, 15000, 16000, 17000, 18000, 19000, 20000, 21000, 22000, 23000, 24000, 25000, 26000, 27000, 28000, 29000, 30000, 31000, 32000, 33000, 34000, 35000, 36000, 37000, 38000, 39000, 40000, 41000, 42000, 43000, 44000, 45000, 46000, 47000, 48000, 49000, 50000, 51000, 52000, 53000, 54000, 55000, 56000]
noncomputable def espN198 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num198 : analizaNum true n198 = espN198 := by
  decide +kernel

-- ley-de-concurso-preventivo · disposicion-final
noncomputable def n199 : List Nat := [1000]
noncomputable def espN199 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num199 : analizaNum true n199 = espN199 := by
  decide +kernel

-- ley-de-condonacion-de-tributos-intereses-de-mora-y-multas-por-ob · articulo
noncomputable def n200 : List Nat := [1000, 2000, 3000, 4000, 5000, 6000, 7000]
noncomputable def espN200 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num200 : analizaNum true n200 = espN200 := by
  decide +kernel

-- ley-de-condonacion-de-tributos-intereses-de-mora-y-multas-por-ob · disposicion-final
noncomputable def n201 : List Nat := [1000]
noncomputable def espN201 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num201 : analizaNum true n201 = espN201 := by
  decide +kernel

-- ley-de-condonacion-de-tributos-intereses-de-mora-y-multas-por-ob · disposicion-general
noncomputable def n202 : List Nat := [1000]
noncomputable def espN202 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num202 : analizaNum true n202 = espN202 := by
  decide +kernel

-- ley-de-condonacion-del-pago-de-los-intereses-normales-y-de-mora-d · articulo
noncomputable def n203 : List Nat := [1000, 2000]
noncomputable def espN203 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num203 : analizaNum true n203 = espN203 := by
  decide +kernel

-- ley-de-control-tributario-y-financiero · articulo
noncomputable def n204 : List Nat := [1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000, 10000, 11000, 12000, 13000, 14000, 15000, 16000, 17000, 18000, 19000, 20000, 21000, 22000, 23000, 24000, 25000, 26000, 27000, 28000, 29000, 30000, 31000, 32000, 33000, 34000, 35000, 36000, 37000, 38000, 39000, 40000, 41000, 42000, 43000, 44000, 45000, 46000, 47000, 48000, 49000, 50000, 51000, 52000, 53000, 54000, 55000, 56000, 57000, 58000, 59000, 60000, 61000, 62000, 63000, 64000, 65000, 66000, 67000, 68000, 69000, 70000, 71000, 72000, 73000, 74000, 75000, 76000, 77000, 78000, 79000, 80000, 81000, 82000, 83000, 84000]
noncomputable def espN204 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num204 : analizaNum true n204 = espN204 := by
  decide +kernel

-- ley-de-control-tributario-y-financiero · disposicion-final
noncomputable def n205 : List Nat := [1000]
noncomputable def espN205 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num205 : analizaNum true n205 = espN205 := by
  decide +kernel

-- ley-de-control-tributario-y-financiero · disposicion-transitoria
noncomputable def n206 : List Nat := [1000, 2000, 3000, 4000, 5000, 6000, 7000]
noncomputable def espN206 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num206 : analizaNum true n206 = espN206 := by
  decide +kernel

-- ley-de-creacion-de-fondos-de-desarrollo-gremial-agropecuario · articulo
noncomputable def n207 : List Nat := [1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000, 10000]
noncomputable def espN207 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num207 : analizaNum true n207 = espN207 := by
  decide +kernel

-- ley-de-creacion-de-fondos-de-desarrollo-gremial-agropecuario · disposicion-final
noncomputable def n208 : List Nat := [1000]
noncomputable def espN208 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num208 : analizaNum true n208 = espN208 := by
  decide +kernel

-- ley-de-creacion-de-fondos-para-el-desarrollo-de-la-infancia · articulo
noncomputable def n209 : List Nat := [1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000, 10000]
noncomputable def espN209 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num209 : analizaNum true n209 = espN209 := by
  decide +kernel

-- ley-de-creacion-de-la-casa-de-montalvo · articulo
noncomputable def n210 : List Nat := [1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000, 10000, 11000, 12000]
noncomputable def espN210 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num210 : analizaNum true n210 = espN210 := by
  decide +kernel

-- ley-de-creacion-de-la-casa-de-montalvo · disposicion-final
noncomputable def n211 : List Nat := [1000]
noncomputable def espN211 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num211 : analizaNum true n211 = espN211 := by
  decide +kernel

-- ley-de-creacion-de-la-casa-de-montalvo · disposicion-transitoria
noncomputable def n212 : List Nat := [1000]
noncomputable def espN212 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num212 : analizaNum true n212 = espN212 := by
  decide +kernel

-- ley-de-creacion-de-la-provincia-de-orellana · articulo
noncomputable def n213 : List Nat := [1000, 2000, 3000, 4000, 5000]
noncomputable def espN213 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num213 : analizaNum true n213 = espN213 := by
  decide +kernel

-- ley-de-creacion-de-la-provincia-de-orellana · disposicion-final
noncomputable def n214 : List Nat := [1000]
noncomputable def espN214 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num214 : analizaNum true n214 = espN214 := by
  decide +kernel

-- ley-de-creacion-de-la-provincia-de-orellana · disposicion-transitoria
noncomputable def n215 : List Nat := [1000, 2000]
noncomputable def espN215 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num215 : analizaNum true n215 = espN215 := by
  decide +kernel

-- ley-de-creacion-de-la-provincia-de-santa-elena · articulo
noncomputable def n216 : List Nat := [1000, 2000, 3000]
noncomputable def espN216 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num216 : analizaNum true n216 = espN216 := by
  decide +kernel

-- ley-de-creacion-de-la-provincia-de-santa-elena · disposicion-final
noncomputable def n217 : List Nat := [1000]
noncomputable def espN217 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num217 : analizaNum true n217 = espN217 := by
  decide +kernel

-- ley-de-creacion-de-la-provincia-de-santa-elena · disposicion-transitoria
noncomputable def n218 : List Nat := [1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000]
noncomputable def espN218 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num218 : analizaNum true n218 = espN218 := by
  decide +kernel

-- ley-de-creacion-de-la-provincia-de-santo-domingo-de-los-tsachilas · articulo
noncomputable def n219 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN219 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num219 : analizaNum true n219 = espN219 := by
  decide +kernel

-- ley-de-creacion-de-la-provincia-de-santo-domingo-de-los-tsachilas · disposicion-final
noncomputable def n220 : List Nat := [1000]
noncomputable def espN220 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num220 : analizaNum true n220 = espN220 := by
  decide +kernel

-- ley-de-creacion-de-la-provincia-de-santo-domingo-de-los-tsachilas · disposicion-general
noncomputable def n221 : List Nat := [1000]
noncomputable def espN221 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num221 : analizaNum true n221 = espN221 := by
  decide +kernel

-- ley-de-creacion-de-la-provincia-de-santo-domingo-de-los-tsachilas · disposicion-transitoria
noncomputable def n222 : List Nat := [1000, 2000, 3000, 4000, 5000]
noncomputable def espN222 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num222 : analizaNum true n222 = espN222 := by
  decide +kernel

-- ley-de-creacion-de-la-provincia-de-sucumbios · articulo
noncomputable def n223 : List Nat := [1000, 2000, 3000, 4000, 5000, 6000, 7000]
noncomputable def espN223 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num223 : analizaNum true n223 = espN223 := by
  decide +kernel

-- ley-de-creacion-de-la-provincia-de-sucumbios · disposicion-final
noncomputable def n224 : List Nat := [1000]
noncomputable def espN224 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num224 : analizaNum true n224 = espN224 := by
  decide +kernel

-- ley-de-creacion-de-la-provincia-de-sucumbios · disposicion-transitoria
noncomputable def n225 : List Nat := [1000, 2000, 3000, 4000, 5000]
noncomputable def espN225 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num225 : analizaNum true n225 = espN225 := by
  decide +kernel

-- ley-de-creacion-de-la-universidad-bolivariana-del-ecuador · articulo
noncomputable def n226 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN226 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num226 : analizaNum true n226 = espN226 := by
  decide +kernel

-- ley-de-creacion-de-la-universidad-bolivariana-del-ecuador · disposicion-final
noncomputable def n227 : List Nat := [1000]
noncomputable def espN227 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num227 : analizaNum true n227 = espN227 := by
  decide +kernel

-- ley-de-creacion-de-la-universidad-bolivariana-del-ecuador · disposicion-general
noncomputable def n228 : List Nat := [1000]
noncomputable def espN228 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num228 : analizaNum true n228 = espN228 := by
  decide +kernel

-- ley-de-creacion-de-la-universidad-bolivariana-del-ecuador · disposicion-transitoria
noncomputable def n229 : List Nat := [1000, 2000, 3000]
noncomputable def espN229 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num229 : analizaNum true n229 = espN229 := by
  decide +kernel

-- ley-de-creacion-de-la-universidad-de-investigacion-de-tecnologia · articulo
noncomputable def n230 : List Nat := [1000, 2000, 3000]
noncomputable def espN230 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num230 : analizaNum true n230 = espN230 := by
  decide +kernel

-- ley-de-creacion-de-la-universidad-de-investigacion-de-tecnologia · disposicion-final
noncomputable def n231 : List Nat := [1000]
noncomputable def espN231 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num231 : analizaNum true n231 = espN231 := by
  decide +kernel

-- ley-de-creacion-de-la-universidad-de-investigacion-de-tecnologia · disposicion-general
noncomputable def n232 : List Nat := [1000]
noncomputable def espN232 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num232 : analizaNum true n232 = espN232 := by
  decide +kernel

-- ley-de-creacion-de-la-universidad-de-investigacion-de-tecnologia · disposicion-transitoria
noncomputable def n233 : List Nat := [1000, 2000, 3000, 4000, 5000, 6000]
noncomputable def espN233 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num233 : analizaNum true n233 = espN233 := by
  decide +kernel

-- ley-de-creacion-de-la-universidad-de-las-artes · articulo
noncomputable def n234 : List Nat := [1000, 2000, 3000]
noncomputable def espN234 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num234 : analizaNum true n234 = espN234 := by
  decide +kernel

-- ley-de-creacion-de-la-universidad-de-las-artes · disposicion-final
noncomputable def n235 : List Nat := [1000]
noncomputable def espN235 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num235 : analizaNum true n235 = espN235 := by
  decide +kernel

-- ley-de-creacion-de-la-universidad-de-las-artes · disposicion-general
noncomputable def n236 : List Nat := [1000]
noncomputable def espN236 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num236 : analizaNum true n236 = espN236 := by
  decide +kernel

-- ley-de-creacion-de-la-universidad-de-las-artes · disposicion-transitoria
noncomputable def n237 : List Nat := [1000, 2000, 3000, 4000, 5000, 6000]
noncomputable def espN237 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num237 : analizaNum true n237 = espN237 := by
  decide +kernel

-- ley-de-creacion-de-la-universidad-de-seguridad-ciudadana-y-cienci · articulo
noncomputable def n238 : List Nat := [1000, 2000, 3000, 4000, 5000]
noncomputable def espN238 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num238 : analizaNum true n238 = espN238 := by
  decide +kernel

-- ley-de-creacion-de-la-universidad-de-seguridad-ciudadana-y-cienci · disposicion-final
noncomputable def n239 : List Nat := [1000]
noncomputable def espN239 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num239 : analizaNum true n239 = espN239 := by
  decide +kernel

-- ley-de-creacion-de-la-universidad-de-seguridad-ciudadana-y-cienci · disposicion-general
noncomputable def n240 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN240 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num240 : analizaNum true n240 = espN240 := by
  decide +kernel

-- ley-de-creacion-de-la-universidad-de-seguridad-ciudadana-y-cienci · disposicion-transitoria
noncomputable def n241 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN241 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num241 : analizaNum true n241 = espN241 := by
  decide +kernel

-- ley-de-creacion-de-la-universidad-del-rio-udr · articulo
noncomputable def n242 : List Nat := [1000, 2000, 3000]
noncomputable def espN242 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num242 : analizaNum true n242 = espN242 := by
  decide +kernel

-- ley-de-creacion-de-la-universidad-del-rio-udr · disposicion-final
noncomputable def n243 : List Nat := [1000]
noncomputable def espN243 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num243 : analizaNum true n243 = espN243 := by
  decide +kernel

-- ley-de-creacion-de-la-universidad-del-rio-udr · disposicion-general
noncomputable def n244 : List Nat := [1000]
noncomputable def espN244 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num244 : analizaNum true n244 = espN244 := by
  decide +kernel

-- ley-de-creacion-de-la-universidad-del-rio-udr · disposicion-transitoria
noncomputable def n245 : List Nat := [1000, 2000, 3000]
noncomputable def espN245 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num245 : analizaNum true n245 = espN245 := by
  decide +kernel

-- ley-de-creacion-de-la-universidad-estatal-amazonica · articulo
noncomputable def n246 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN246 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num246 : analizaNum true n246 = espN246 := by
  decide +kernel

-- ley-de-creacion-de-la-universidad-estatal-amazonica · disposicion-final
noncomputable def n247 : List Nat := [1000]
noncomputable def espN247 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num247 : analizaNum true n247 = espN247 := by
  decide +kernel

-- ley-de-creacion-de-la-universidad-estatal-amazonica · disposicion-transitoria
noncomputable def n248 : List Nat := [1000]
noncomputable def espN248 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num248 : analizaNum true n248 = espN248 := by
  decide +kernel

-- ley-de-creacion-de-la-universidad-intercultural-de-las-nacionalid · articulo
noncomputable def n249 : List Nat := [1000, 2000, 3000, 4000, 5000, 6000]
noncomputable def espN249 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num249 : analizaNum true n249 = espN249 := by
  decide +kernel

-- ley-de-creacion-de-la-universidad-intercultural-de-las-nacionalid · disposicion-final
noncomputable def n250 : List Nat := [1000]
noncomputable def espN250 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num250 : analizaNum true n250 = espN250 := by
  decide +kernel

-- ley-de-creacion-de-la-universidad-intercultural-de-las-nacionalid · disposicion-transitoria
noncomputable def n251 : List Nat := [1000, 2000, 3000, 4000, 5000, 6000, 7000]
noncomputable def espN251 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num251 : analizaNum true n251 = espN251 := by
  decide +kernel

-- ley-de-creacion-de-la-universidad-intercultural-de-las-nacionalid · unica · disposicion-transitoria
noncomputable def n252 : List Nat := [2021000]
noncomputable def espN252 : InformeNum := { ordenada := true, duplicados := [], huecos := [(1, 2020)] }
theorem num252 : analizaNum true n252 = espN252 := by
  decide +kernel

-- ley-de-creacion-de-la-universidad-nacional-de-educacion-unae · articulo
noncomputable def n253 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN253 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num253 : analizaNum true n253 = espN253 := by
  decide +kernel

-- ley-de-creacion-de-la-universidad-nacional-de-educacion-unae · disposicion-final
noncomputable def n254 : List Nat := [1000]
noncomputable def espN254 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num254 : analizaNum true n254 = espN254 := by
  decide +kernel

-- ley-de-creacion-de-la-universidad-nacional-de-educacion-unae · disposicion-general
noncomputable def n255 : List Nat := [1000]
noncomputable def espN255 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num255 : analizaNum true n255 = espN255 := by
  decide +kernel

-- ley-de-creacion-de-la-universidad-nacional-de-educacion-unae · disposicion-transitoria
noncomputable def n256 : List Nat := [1000, 2000, 3000, 4000, 5000, 6000]
noncomputable def espN256 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num256 : analizaNum true n256 = espN256 := by
  decide +kernel

-- ley-de-creacion-de-la-universidad-publica-de-santo-domingo-de-los · articulo
noncomputable def n257 : List Nat := [1000, 2000, 3000, 4000, 5000, 6000, 7000]
noncomputable def espN257 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num257 : analizaNum true n257 = espN257 := by
  decide +kernel

-- ley-de-creacion-de-la-universidad-publica-de-santo-domingo-de-los · disposicion-final
noncomputable def n258 : List Nat := [1000]
noncomputable def espN258 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num258 : analizaNum true n258 = espN258 := by
  decide +kernel

-- ley-de-creacion-de-la-universidad-publica-de-santo-domingo-de-los · disposicion-general
noncomputable def n259 : List Nat := [1000, 2000]
noncomputable def espN259 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num259 : analizaNum true n259 = espN259 := by
  decide +kernel

-- ley-de-creacion-de-la-universidad-publica-de-santo-domingo-de-los · disposicion-transitoria
noncomputable def n260 : List Nat := [1000, 2000, 3000, 4000, 5000]
noncomputable def espN260 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num260 : analizaNum true n260 = espN260 := by
  decide +kernel

-- ley-de-creacion-de-la-universidad-regional-amazonica-ikiam · articulo
noncomputable def n261 : List Nat := [1000, 2000, 3000]
noncomputable def espN261 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num261 : analizaNum true n261 = espN261 := by
  decide +kernel

-- ley-de-creacion-de-la-universidad-regional-amazonica-ikiam · disposicion-final
noncomputable def n262 : List Nat := [1000]
noncomputable def espN262 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num262 : analizaNum true n262 = espN262 := by
  decide +kernel

-- ley-de-creacion-de-la-universidad-regional-amazonica-ikiam · disposicion-general
noncomputable def n263 : List Nat := [1000]
noncomputable def espN263 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num263 : analizaNum true n263 = espN263 := by
  decide +kernel

-- ley-de-creacion-de-la-universidad-regional-amazonica-ikiam · disposicion-transitoria
noncomputable def n264 : List Nat := [1000, 2000, 3000, 4000, 5000, 6000]
noncomputable def espN264 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num264 : analizaNum true n264 = espN264 := by
  decide +kernel

-- ley-de-creacion-del-canton-alfredo-baquerizo-moreno · articulo
noncomputable def n265 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN265 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num265 : analizaNum true n265 = espN265 := by
  decide +kernel

-- ley-de-creacion-del-canton-alfredo-baquerizo-moreno · disposicion-transitoria
noncomputable def n266 : List Nat := [1000, 2000]
noncomputable def espN266 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num266 : analizaNum true n266 = espN266 := by
  decide +kernel

-- ley-de-creacion-del-canton-arajuno · articulo
noncomputable def n267 : List Nat := [1000, 2000, 3000, 4000, 5000]
noncomputable def espN267 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num267 : analizaNum true n267 = espN267 := by
  decide +kernel

-- ley-de-creacion-del-canton-arajuno · disposicion-final
noncomputable def n268 : List Nat := [1000]
noncomputable def espN268 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num268 : analizaNum true n268 = espN268 := by
  decide +kernel

-- ley-de-creacion-del-canton-arajuno · disposicion-transitoria
noncomputable def n269 : List Nat := [1000, 2000, 3000]
noncomputable def espN269 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num269 : analizaNum true n269 = espN269 := by
  decide +kernel

-- ley-de-creacion-del-canton-atacames · articulo
noncomputable def n270 : List Nat := [1000, 2000, 3000, 4000, 5000]
noncomputable def espN270 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num270 : analizaNum true n270 = espN270 := by
  decide +kernel

-- ley-de-creacion-del-canton-atacames · disposicion-transitoria
noncomputable def n271 : List Nat := [1000, 2000]
noncomputable def espN271 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num271 : analizaNum true n271 = espN271 := by
  decide +kernel

-- ley-de-creacion-del-canton-balao · articulo
noncomputable def n272 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN272 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num272 : analizaNum true n272 = espN272 := by
  decide +kernel

-- ley-de-creacion-del-canton-balao · disposicion-final
noncomputable def n273 : List Nat := [1000]
noncomputable def espN273 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num273 : analizaNum true n273 = espN273 := by
  decide +kernel

-- ley-de-creacion-del-canton-balao · disposicion-transitoria
noncomputable def n274 : List Nat := [1000, 2000]
noncomputable def espN274 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num274 : analizaNum true n274 = espN274 := by
  decide +kernel

-- ley-de-creacion-del-canton-balsas · articulo
noncomputable def n275 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN275 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num275 : analizaNum true n275 = espN275 := by
  decide +kernel

-- ley-de-creacion-del-canton-balsas · disposicion-transitoria
noncomputable def n276 : List Nat := [1000]
noncomputable def espN276 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num276 : analizaNum true n276 = espN276 := by
  decide +kernel

-- ley-de-creacion-del-canton-bolivar-lcc-bolivar · articulo
noncomputable def n277 : List Nat := [1000, 2000, 3000, 4000, 5000]
noncomputable def espN277 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num277 : analizaNum true n277 = espN277 := by
  decide +kernel

-- ley-de-creacion-del-canton-buena-fe · articulo
noncomputable def n278 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN278 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num278 : analizaNum true n278 = espN278 := by
  decide +kernel

-- ley-de-creacion-del-canton-buena-fe · disposicion-final
noncomputable def n279 : List Nat := [1000]
noncomputable def espN279 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num279 : analizaNum true n279 = espN279 := by
  decide +kernel

-- ley-de-creacion-del-canton-buena-fe · disposicion-transitoria
noncomputable def n280 : List Nat := [1000, 2000]
noncomputable def espN280 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num280 : analizaNum true n280 = espN280 := by
  decide +kernel

-- ley-de-creacion-del-canton-camilo-ponce-enriquez · articulo
noncomputable def n281 : List Nat := [1000, 2000, 3000, 4000, 5000]
noncomputable def espN281 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num281 : analizaNum true n281 = espN281 := by
  decide +kernel

-- ley-de-creacion-del-canton-camilo-ponce-enriquez · disposicion-final
noncomputable def n282 : List Nat := [1000]
noncomputable def espN282 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num282 : analizaNum true n282 = espN282 := by
  decide +kernel

-- ley-de-creacion-del-canton-camilo-ponce-enriquez · disposicion-transitoria
noncomputable def n283 : List Nat := [1000]
noncomputable def espN283 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num283 : analizaNum true n283 = espN283 := by
  decide +kernel

-- ley-de-creacion-del-canton-carlos-julio-arosemena-tola · articulo
noncomputable def n284 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN284 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num284 : analizaNum true n284 = espN284 := by
  decide +kernel

-- ley-de-creacion-del-canton-carlos-julio-arosemena-tola · disposicion-final
noncomputable def n285 : List Nat := [1000]
noncomputable def espN285 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num285 : analizaNum true n285 = espN285 := by
  decide +kernel

-- ley-de-creacion-del-canton-carlos-julio-arosemena-tola · disposicion-transitoria
noncomputable def n286 : List Nat := [1000, 2000]
noncomputable def espN286 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num286 : analizaNum true n286 = espN286 := by
  decide +kernel

-- ley-de-creacion-del-canton-centinela-del-condor · articulo
noncomputable def n287 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN287 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num287 : analizaNum true n287 = espN287 := by
  decide +kernel

-- ley-de-creacion-del-canton-centinela-del-condor · disposicion-transitoria
noncomputable def n288 : List Nat := [1000, 2000]
noncomputable def espN288 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num288 : analizaNum true n288 = espN288 := by
  decide +kernel

-- ley-de-creacion-del-canton-cevallos-lcc-canton-cevallos · articulo
noncomputable def n289 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN289 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num289 : analizaNum true n289 = espN289 := by
  decide +kernel

-- ley-de-creacion-del-canton-cevallos-lcc-canton-cevallos · disposicion-final
noncomputable def n290 : List Nat := [1000]
noncomputable def espN290 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num290 : analizaNum true n290 = espN290 := by
  decide +kernel

-- ley-de-creacion-del-canton-cevallos-lcc-canton-cevallos · disposicion-transitoria
noncomputable def n291 : List Nat := [1000, 2000]
noncomputable def espN291 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num291 : analizaNum true n291 = espN291 := by
  decide +kernel

-- ley-de-creacion-del-canton-chaguarpamba · articulo
noncomputable def n292 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN292 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num292 : analizaNum true n292 = espN292 := by
  decide +kernel

-- ley-de-creacion-del-canton-chaguarpamba · disposicion-final
noncomputable def n293 : List Nat := [1000]
noncomputable def espN293 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num293 : analizaNum true n293 = espN293 := by
  decide +kernel

-- ley-de-creacion-del-canton-chaguarpamba · disposicion-transitoria
noncomputable def n294 : List Nat := [1000]
noncomputable def espN294 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num294 : analizaNum true n294 = espN294 := by
  decide +kernel

-- ley-de-creacion-del-canton-chambo · articulo
noncomputable def n295 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN295 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num295 : analizaNum true n295 = espN295 := by
  decide +kernel

-- ley-de-creacion-del-canton-chambo · disposicion-final
noncomputable def n296 : List Nat := [1000]
noncomputable def espN296 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num296 : analizaNum true n296 = espN296 := by
  decide +kernel

-- ley-de-creacion-del-canton-chambo · disposicion-transitoria
noncomputable def n297 : List Nat := [1000, 2000]
noncomputable def espN297 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num297 : analizaNum true n297 = espN297 := by
  decide +kernel

-- ley-de-creacion-del-canton-chilla · articulo
noncomputable def n298 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN298 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num298 : analizaNum true n298 = espN298 := by
  decide +kernel

-- ley-de-creacion-del-canton-chilla · disposicion-final
noncomputable def n299 : List Nat := [1000]
noncomputable def espN299 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num299 : analizaNum true n299 = espN299 := by
  decide +kernel

-- ley-de-creacion-del-canton-chilla · disposicion-transitoria
noncomputable def n300 : List Nat := [1000, 2000]
noncomputable def espN300 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num300 : analizaNum true n300 = espN300 := by
  decide +kernel

-- ley-de-creacion-del-canton-chordeleg · articulo
noncomputable def n301 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN301 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num301 : analizaNum true n301 = espN301 := by
  decide +kernel

-- ley-de-creacion-del-canton-chordeleg · disposicion-final
noncomputable def n302 : List Nat := [1000]
noncomputable def espN302 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num302 : analizaNum true n302 = espN302 := by
  decide +kernel

-- ley-de-creacion-del-canton-chordeleg · disposicion-transitoria
noncomputable def n303 : List Nat := [1000]
noncomputable def espN303 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num303 : analizaNum true n303 = espN303 := by
  decide +kernel

-- ley-de-creacion-del-canton-colimes · articulo
noncomputable def n304 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN304 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num304 : analizaNum true n304 = espN304 := by
  decide +kernel

-- ley-de-creacion-del-canton-colimes · disposicion-final
noncomputable def n305 : List Nat := [1000]
noncomputable def espN305 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num305 : analizaNum true n305 = espN305 := by
  decide +kernel

-- ley-de-creacion-del-canton-colimes · disposicion-transitoria
noncomputable def n306 : List Nat := [1000, 2000]
noncomputable def espN306 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num306 : analizaNum true n306 = espN306 := by
  decide +kernel

-- ley-de-creacion-del-canton-cuyabeno · articulo
noncomputable def n307 : List Nat := [1000, 2000, 3000]
noncomputable def espN307 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num307 : analizaNum true n307 = espN307 := by
  decide +kernel

-- ley-de-creacion-del-canton-cuyabeno · disposicion-final
noncomputable def n308 : List Nat := [1000]
noncomputable def espN308 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num308 : analizaNum true n308 = espN308 := by
  decide +kernel

-- ley-de-creacion-del-canton-cuyabeno · disposicion-transitoria
noncomputable def n309 : List Nat := [1000, 2000]
noncomputable def espN309 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num309 : analizaNum true n309 = espN309 := by
  decide +kernel

-- ley-de-creacion-del-canton-deleg · articulo
noncomputable def n310 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN310 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num310 : analizaNum true n310 = espN310 := by
  decide +kernel

-- ley-de-creacion-del-canton-deleg · disposicion-final
noncomputable def n311 : List Nat := [1000]
noncomputable def espN311 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num311 : analizaNum true n311 = espN311 := by
  decide +kernel

-- ley-de-creacion-del-canton-deleg · disposicion-transitoria
noncomputable def n312 : List Nat := [1000, 2000]
noncomputable def espN312 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num312 : analizaNum true n312 = espN312 := by
  decide +kernel

-- ley-de-creacion-del-canton-duran · articulo
noncomputable def n313 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN313 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num313 : analizaNum true n313 = espN313 := by
  decide +kernel

-- ley-de-creacion-del-canton-duran · disposicion-final
noncomputable def n314 : List Nat := [1000]
noncomputable def espN314 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num314 : analizaNum true n314 = espN314 := by
  decide +kernel

-- ley-de-creacion-del-canton-duran · disposicion-transitoria
noncomputable def n315 : List Nat := [1000]
noncomputable def espN315 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num315 : analizaNum true n315 = espN315 := by
  decide +kernel

-- ley-de-creacion-del-canton-el-chaco · articulo
noncomputable def n316 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN316 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num316 : analizaNum true n316 = espN316 := by
  decide +kernel

-- ley-de-creacion-del-canton-el-chaco · disposicion-transitoria
noncomputable def n317 : List Nat := [1000, 2000]
noncomputable def espN317 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num317 : analizaNum true n317 = espN317 := by
  decide +kernel

-- ley-de-creacion-del-canton-el-pan-en-la-provincia-del-azuay · articulo
noncomputable def n318 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN318 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num318 : analizaNum true n318 = espN318 := by
  decide +kernel

-- ley-de-creacion-del-canton-el-pan-en-la-provincia-del-azuay · disposicion-final
noncomputable def n319 : List Nat := [1000]
noncomputable def espN319 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num319 : analizaNum true n319 = espN319 := by
  decide +kernel

-- ley-de-creacion-del-canton-el-pan-en-la-provincia-del-azuay · disposicion-transitoria
noncomputable def n320 : List Nat := [1000, 2000]
noncomputable def espN320 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num320 : analizaNum true n320 = espN320 := by
  decide +kernel

-- ley-de-creacion-del-canton-el-pangui · articulo
noncomputable def n321 : List Nat := [1000, 2000, 3000, 4000, 5000]
noncomputable def espN321 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num321 : analizaNum true n321 = espN321 := by
  decide +kernel

-- ley-de-creacion-del-canton-el-pangui · disposicion-final
noncomputable def n322 : List Nat := [1000]
noncomputable def espN322 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num322 : analizaNum true n322 = espN322 := by
  decide +kernel

-- ley-de-creacion-del-canton-el-pangui · disposicion-transitoria
noncomputable def n323 : List Nat := [1000, 2000]
noncomputable def espN323 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num323 : analizaNum true n323 = espN323 := by
  decide +kernel

-- ley-de-creacion-del-canton-el-tambo · articulo
noncomputable def n324 : List Nat := [1000, 2000, 3000, 4000, 5000]
noncomputable def espN324 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num324 : analizaNum true n324 = espN324 := by
  decide +kernel

-- ley-de-creacion-del-canton-el-tambo · disposicion-final
noncomputable def n325 : List Nat := [1000]
noncomputable def espN325 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num325 : analizaNum true n325 = espN325 := by
  decide +kernel

-- ley-de-creacion-del-canton-el-tambo · disposicion-transitoria
noncomputable def n326 : List Nat := [1000, 2000]
noncomputable def espN326 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num326 : analizaNum true n326 = espN326 := by
  decide +kernel

-- ley-de-creacion-del-canton-flavio-alfaro · articulo
noncomputable def n327 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN327 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num327 : analizaNum true n327 = espN327 := by
  decide +kernel

-- ley-de-creacion-del-canton-flavio-alfaro · disposicion-final
noncomputable def n328 : List Nat := [1000]
noncomputable def espN328 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num328 : analizaNum true n328 = espN328 := by
  decide +kernel

-- ley-de-creacion-del-canton-flavio-alfaro · disposicion-transitoria
noncomputable def n329 : List Nat := [1000, 2000]
noncomputable def espN329 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num329 : analizaNum true n329 = espN329 := by
  decide +kernel

-- ley-de-creacion-del-canton-general-antonio-elizalde · articulo
noncomputable def n330 : List Nat := [1000, 2000, 3000]
noncomputable def espN330 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num330 : analizaNum true n330 = espN330 := by
  decide +kernel

-- ley-de-creacion-del-canton-general-antonio-elizalde · disposicion-transitoria
noncomputable def n331 : List Nat := [1000, 2000]
noncomputable def espN331 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num331 : analizaNum true n331 = espN331 := by
  decide +kernel

-- ley-de-creacion-del-canton-gonzalo-pizarro · articulo
noncomputable def n332 : List Nat := [1000, 2000, 3000, 4000, 5000]
noncomputable def espN332 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num332 : analizaNum true n332 = espN332 := by
  decide +kernel

-- ley-de-creacion-del-canton-gonzalo-pizarro · disposicion-final
noncomputable def n333 : List Nat := [1000]
noncomputable def espN333 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num333 : analizaNum true n333 = espN333 := by
  decide +kernel

-- ley-de-creacion-del-canton-gonzalo-pizarro · disposicion-transitoria
noncomputable def n334 : List Nat := [1000, 2000]
noncomputable def espN334 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num334 : analizaNum true n334 = espN334 := by
  decide +kernel

-- ley-de-creacion-del-canton-guachapala · articulo
noncomputable def n335 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN335 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num335 : analizaNum true n335 = espN335 := by
  decide +kernel

-- ley-de-creacion-del-canton-guachapala · disposicion-final
noncomputable def n336 : List Nat := [1000]
noncomputable def espN336 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num336 : analizaNum true n336 = espN336 := by
  decide +kernel

-- ley-de-creacion-del-canton-guachapala · disposicion-transitoria
noncomputable def n337 : List Nat := [1000]
noncomputable def espN337 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num337 : analizaNum true n337 = espN337 := by
  decide +kernel

-- ley-de-creacion-del-canton-huamboya · articulo
noncomputable def n338 : List Nat := [1000, 2000, 3000, 4000, 5000]
noncomputable def espN338 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num338 : analizaNum true n338 = espN338 := by
  decide +kernel

-- ley-de-creacion-del-canton-huamboya · disposicion-transitoria
noncomputable def n339 : List Nat := [1000, 2000]
noncomputable def espN339 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num339 : analizaNum true n339 = espN339 := by
  decide +kernel

-- ley-de-creacion-del-canton-isidro-ayora · articulo
noncomputable def n340 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN340 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num340 : analizaNum true n340 = espN340 := by
  decide +kernel

-- ley-de-creacion-del-canton-isidro-ayora · disposicion-final
noncomputable def n341 : List Nat := [1000]
noncomputable def espN341 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num341 : analizaNum true n341 = espN341 := by
  decide +kernel

-- ley-de-creacion-del-canton-isidro-ayora · disposicion-transitoria
noncomputable def n342 : List Nat := [1000, 2000]
noncomputable def espN342 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num342 : analizaNum true n342 = espN342 := by
  decide +kernel

-- ley-de-creacion-del-canton-jama · articulo
noncomputable def n343 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN343 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num343 : analizaNum true n343 = espN343 := by
  decide +kernel

-- ley-de-creacion-del-canton-jama · disposicion-final
noncomputable def n344 : List Nat := [1000]
noncomputable def espN344 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num344 : analizaNum true n344 = espN344 := by
  decide +kernel

-- ley-de-creacion-del-canton-jama · disposicion-transitoria
noncomputable def n345 : List Nat := [1000, 2000]
noncomputable def espN345 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num345 : analizaNum true n345 = espN345 := by
  decide +kernel

-- ley-de-creacion-del-canton-la-concordia · articulo
noncomputable def n346 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN346 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num346 : analizaNum true n346 = espN346 := by
  decide +kernel

-- ley-de-creacion-del-canton-la-concordia · disposicion-final
noncomputable def n347 : List Nat := [1000]
noncomputable def espN347 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num347 : analizaNum true n347 = espN347 := by
  decide +kernel

-- ley-de-creacion-del-canton-la-concordia · disposicion-transitoria
noncomputable def n348 : List Nat := [1000, 2000]
noncomputable def espN348 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num348 : analizaNum true n348 = espN348 := by
  decide +kernel

-- ley-de-creacion-del-canton-la-joya-de-los-sachas · articulo
noncomputable def n349 : List Nat := [1000, 2000, 3000, 4000, 5000]
noncomputable def espN349 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num349 : analizaNum true n349 = espN349 := by
  decide +kernel

-- ley-de-creacion-del-canton-la-joya-de-los-sachas · disposicion-final
noncomputable def n350 : List Nat := [1000]
noncomputable def espN350 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num350 : analizaNum true n350 = espN350 := by
  decide +kernel

-- ley-de-creacion-del-canton-la-joya-de-los-sachas · disposicion-transitoria
noncomputable def n351 : List Nat := [1000]
noncomputable def espN351 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num351 : analizaNum true n351 = espN351 := by
  decide +kernel

-- ley-de-creacion-del-canton-la-mana-lcc-la-mana · articulo
noncomputable def n352 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN352 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num352 : analizaNum true n352 = espN352 := by
  decide +kernel

-- ley-de-creacion-del-canton-la-mana-lcc-la-mana · disposicion-transitoria
noncomputable def n353 : List Nat := [1000, 2000]
noncomputable def espN353 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num353 : analizaNum true n353 = espN353 := by
  decide +kernel

-- ley-de-creacion-del-canton-las-naves · articulo
noncomputable def n354 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN354 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num354 : analizaNum true n354 = espN354 := by
  decide +kernel

-- ley-de-creacion-del-canton-las-naves · disposicion-final
noncomputable def n355 : List Nat := [1000]
noncomputable def espN355 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num355 : analizaNum true n355 = espN355 := by
  decide +kernel

-- ley-de-creacion-del-canton-las-naves · disposicion-transitoria
noncomputable def n356 : List Nat := [1000, 2000]
noncomputable def espN356 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num356 : analizaNum true n356 = espN356 := by
  decide +kernel

-- ley-de-creacion-del-canton-logrono · articulo
noncomputable def n357 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN357 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num357 : analizaNum true n357 = espN357 := by
  decide +kernel

-- ley-de-creacion-del-canton-logrono · disposicion-final
noncomputable def n358 : List Nat := [1000]
noncomputable def espN358 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num358 : analizaNum true n358 = espN358 := by
  decide +kernel

-- ley-de-creacion-del-canton-logrono · disposicion-transitoria
noncomputable def n359 : List Nat := [1000, 2000]
noncomputable def espN359 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num359 : analizaNum true n359 = espN359 := by
  decide +kernel

-- ley-de-creacion-del-canton-lomas-de-sargentillo · articulo
noncomputable def n360 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN360 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num360 : analizaNum true n360 = espN360 := by
  decide +kernel

-- ley-de-creacion-del-canton-lomas-de-sargentillo · disposicion-transitoria
noncomputable def n361 : List Nat := [1000, 2000]
noncomputable def espN361 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num361 : analizaNum true n361 = espN361 := by
  decide +kernel

-- ley-de-creacion-del-canton-loreto · articulo
noncomputable def n362 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN362 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num362 : analizaNum true n362 = espN362 := by
  decide +kernel

-- ley-de-creacion-del-canton-loreto · disposicion-final
noncomputable def n363 : List Nat := [1000]
noncomputable def espN363 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num363 : analizaNum true n363 = espN363 := by
  decide +kernel

-- ley-de-creacion-del-canton-loreto · disposicion-transitoria
noncomputable def n364 : List Nat := [1000, 2000]
noncomputable def espN364 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num364 : analizaNum true n364 = espN364 := by
  decide +kernel

-- ley-de-creacion-del-canton-marcabeli · articulo
noncomputable def n365 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN365 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num365 : analizaNum true n365 = espN365 := by
  decide +kernel

-- ley-de-creacion-del-canton-marcabeli · disposicion-final
noncomputable def n366 : List Nat := [1000]
noncomputable def espN366 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num366 : analizaNum true n366 = espN366 := by
  decide +kernel

-- ley-de-creacion-del-canton-marcabeli · disposicion-transitoria
noncomputable def n367 : List Nat := [1000]
noncomputable def espN367 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num367 : analizaNum true n367 = espN367 := by
  decide +kernel

-- ley-de-creacion-del-canton-mocache · articulo
noncomputable def n368 : List Nat := [1000, 2000, 3000]
noncomputable def espN368 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num368 : analizaNum true n368 = espN368 := by
  decide +kernel

-- ley-de-creacion-del-canton-mocache · disposicion-final
noncomputable def n369 : List Nat := [1000]
noncomputable def espN369 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num369 : analizaNum true n369 = espN369 := by
  decide +kernel

-- ley-de-creacion-del-canton-mocache · disposicion-transitoria
noncomputable def n370 : List Nat := [1000, 2000]
noncomputable def espN370 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num370 : analizaNum true n370 = espN370 := by
  decide +kernel

-- ley-de-creacion-del-canton-mocha · articulo
noncomputable def n371 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN371 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num371 : analizaNum true n371 = espN371 := by
  decide +kernel

-- ley-de-creacion-del-canton-mocha · disposicion-final
noncomputable def n372 : List Nat := [1000]
noncomputable def espN372 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num372 : analizaNum true n372 = espN372 := by
  decide +kernel

-- ley-de-creacion-del-canton-mocha · disposicion-transitoria
noncomputable def n373 : List Nat := [1000, 2000]
noncomputable def espN373 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num373 : analizaNum true n373 = espN373 := by
  decide +kernel

-- ley-de-creacion-del-canton-nabon · articulo
noncomputable def n374 : List Nat := [1000, 2000, 3000]
noncomputable def espN374 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num374 : analizaNum true n374 = espN374 := by
  decide +kernel

-- ley-de-creacion-del-canton-nabon · disposicion-final
noncomputable def n375 : List Nat := [1000]
noncomputable def espN375 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num375 : analizaNum true n375 = espN375 := by
  decide +kernel

-- ley-de-creacion-del-canton-nabon · disposicion-transitoria
noncomputable def n376 : List Nat := [1000, 2000]
noncomputable def espN376 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num376 : analizaNum true n376 = espN376 := by
  decide +kernel

-- ley-de-creacion-del-canton-nangaritza · articulo
noncomputable def n377 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN377 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num377 : analizaNum true n377 = espN377 := by
  decide +kernel

-- ley-de-creacion-del-canton-nangaritza · disposicion-final
noncomputable def n378 : List Nat := [1000]
noncomputable def espN378 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num378 : analizaNum true n378 = espN378 := by
  decide +kernel

-- ley-de-creacion-del-canton-nangaritza · disposicion-transitoria
noncomputable def n379 : List Nat := [1000, 2000]
noncomputable def espN379 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num379 : analizaNum true n379 = espN379 := by
  decide +kernel

-- ley-de-creacion-del-canton-nobol · articulo
noncomputable def n380 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN380 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num380 : analizaNum true n380 = espN380 := by
  decide +kernel

-- ley-de-creacion-del-canton-nobol · disposicion-transitoria
noncomputable def n381 : List Nat := [1000, 2000]
noncomputable def espN381 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num381 : analizaNum true n381 = espN381 := by
  decide +kernel

-- ley-de-creacion-del-canton-olmedo · articulo
noncomputable def n382 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN382 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num382 : analizaNum true n382 = espN382 := by
  decide +kernel

-- ley-de-creacion-del-canton-olmedo · disposicion-final
noncomputable def n383 : List Nat := [1000]
noncomputable def espN383 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num383 : analizaNum true n383 = espN383 := by
  decide +kernel

-- ley-de-creacion-del-canton-olmedo · disposicion-transitoria
noncomputable def n384 : List Nat := [1000, 2000]
noncomputable def espN384 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num384 : analizaNum true n384 = espN384 := by
  decide +kernel

-- ley-de-creacion-del-canton-olmedo-loja · articulo
noncomputable def n385 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN385 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num385 : analizaNum true n385 = espN385 := by
  decide +kernel

-- ley-de-creacion-del-canton-olmedo-loja · disposicion-final
noncomputable def n386 : List Nat := [1000]
noncomputable def espN386 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num386 : analizaNum true n386 = espN386 := by
  decide +kernel

-- ley-de-creacion-del-canton-olmedo-loja · disposicion-transitoria
noncomputable def n387 : List Nat := [1000, 2000]
noncomputable def espN387 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num387 : analizaNum true n387 = espN387 := by
  decide +kernel

-- ley-de-creacion-del-canton-ona · articulo
noncomputable def n388 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN388 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num388 : analizaNum true n388 = espN388 := by
  decide +kernel

-- ley-de-creacion-del-canton-ona · disposicion-final
noncomputable def n389 : List Nat := [1000]
noncomputable def espN389 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num389 : analizaNum true n389 = espN389 := by
  decide +kernel

-- ley-de-creacion-del-canton-ona · disposicion-transitoria
noncomputable def n390 : List Nat := [1000, 2000]
noncomputable def espN390 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num390 : analizaNum true n390 = espN390 := by
  decide +kernel

-- ley-de-creacion-del-canton-pablo-sexto · articulo
noncomputable def n391 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN391 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num391 : analizaNum true n391 = espN391 := by
  decide +kernel

-- ley-de-creacion-del-canton-pablo-sexto · disposicion-final
noncomputable def n392 : List Nat := [1000]
noncomputable def espN392 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num392 : analizaNum true n392 = espN392 := by
  decide +kernel

-- ley-de-creacion-del-canton-pablo-sexto · disposicion-transitoria
noncomputable def n393 : List Nat := [1000, 2000]
noncomputable def espN393 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num393 : analizaNum true n393 = espN393 := by
  decide +kernel

-- ley-de-creacion-del-canton-palanda · articulo
noncomputable def n394 : List Nat := [1000, 2000, 3000]
noncomputable def espN394 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num394 : analizaNum true n394 = espN394 := by
  decide +kernel

-- ley-de-creacion-del-canton-palanda · disposicion-final
noncomputable def n395 : List Nat := [1000]
noncomputable def espN395 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num395 : analizaNum true n395 = espN395 := by
  decide +kernel

-- ley-de-creacion-del-canton-palanda · disposicion-transitoria
noncomputable def n396 : List Nat := [1000, 2000]
noncomputable def espN396 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num396 : analizaNum true n396 = espN396 := by
  decide +kernel

-- ley-de-creacion-del-canton-palestina · articulo
noncomputable def n397 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN397 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num397 : analizaNum true n397 = espN397 := by
  decide +kernel

-- ley-de-creacion-del-canton-palestina · disposicion-final
noncomputable def n398 : List Nat := [1000]
noncomputable def espN398 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num398 : analizaNum true n398 = espN398 := by
  decide +kernel

-- ley-de-creacion-del-canton-palestina · disposicion-transitoria
noncomputable def n399 : List Nat := [1000, 2000]
noncomputable def espN399 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num399 : analizaNum true n399 = espN399 := by
  decide +kernel

-- ley-de-creacion-del-canton-pallatanga · articulo
noncomputable def n400 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN400 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num400 : analizaNum true n400 = espN400 := by
  decide +kernel

-- ley-de-creacion-del-canton-pallatanga · disposicion-final
noncomputable def n401 : List Nat := [1000]
noncomputable def espN401 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num401 : analizaNum true n401 = espN401 := by
  decide +kernel

-- ley-de-creacion-del-canton-pallatanga · disposicion-transitoria
noncomputable def n402 : List Nat := [1000, 2000]
noncomputable def espN402 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num402 : analizaNum true n402 = espN402 := by
  decide +kernel

-- ley-de-creacion-del-canton-pedernales · articulo
noncomputable def n403 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN403 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num403 : analizaNum true n403 = espN403 := by
  decide +kernel

-- ley-de-creacion-del-canton-pedernales · disposicion-transitoria
noncomputable def n404 : List Nat := [1000, 2000]
noncomputable def espN404 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num404 : analizaNum true n404 = espN404 := by
  decide +kernel

-- ley-de-creacion-del-canton-pedro-vicente-maldonado · articulo
noncomputable def n405 : List Nat := [1000, 2000, 3000]
noncomputable def espN405 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num405 : analizaNum true n405 = espN405 := by
  decide +kernel

-- ley-de-creacion-del-canton-pedro-vicente-maldonado · disposicion-final
noncomputable def n406 : List Nat := [1000]
noncomputable def espN406 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num406 : analizaNum true n406 = espN406 := by
  decide +kernel

-- ley-de-creacion-del-canton-pedro-vicente-maldonado · disposicion-transitoria
noncomputable def n407 : List Nat := [1000, 2000]
noncomputable def espN407 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num407 : analizaNum true n407 = espN407 := by
  decide +kernel

-- ley-de-creacion-del-canton-pichincha · articulo
noncomputable def n408 : List Nat := [1000, 2000, 3000]
noncomputable def espN408 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num408 : analizaNum true n408 = espN408 := by
  decide +kernel

-- ley-de-creacion-del-canton-pichincha · disposicion-transitoria
noncomputable def n409 : List Nat := [1000, 2000]
noncomputable def espN409 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num409 : analizaNum true n409 = espN409 := by
  decide +kernel

-- ley-de-creacion-del-canton-pindal · articulo
noncomputable def n410 : List Nat := [1000, 2000, 3000, 4000, 5000]
noncomputable def espN410 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num410 : analizaNum true n410 = espN410 := by
  decide +kernel

-- ley-de-creacion-del-canton-pindal · disposicion-transitoria
noncomputable def n411 : List Nat := [1000, 2000]
noncomputable def espN411 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num411 : analizaNum true n411 = espN411 := by
  decide +kernel

-- ley-de-creacion-del-canton-playas · articulo
noncomputable def n412 : List Nat := [1000, 2000, 3000, 4000, 5000]
noncomputable def espN412 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num412 : analizaNum true n412 = espN412 := by
  decide +kernel

-- ley-de-creacion-del-canton-playas · disposicion-final
noncomputable def n413 : List Nat := [1000]
noncomputable def espN413 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num413 : analizaNum true n413 = espN413 := by
  decide +kernel

-- ley-de-creacion-del-canton-playas · disposicion-transitoria
noncomputable def n414 : List Nat := [1000, 2000]
noncomputable def espN414 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num414 : analizaNum true n414 = espN414 := by
  decide +kernel

-- ley-de-creacion-del-canton-pucara-lcc-pucara · articulo
noncomputable def n415 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN415 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num415 : analizaNum true n415 = espN415 := by
  decide +kernel

-- ley-de-creacion-del-canton-pucara-lcc-pucara · disposicion-transitoria
noncomputable def n416 : List Nat := [1000, 2000]
noncomputable def espN416 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num416 : analizaNum true n416 = espN416 := by
  decide +kernel

-- ley-de-creacion-del-canton-puerto-lopez · articulo
noncomputable def n417 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN417 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num417 : analizaNum true n417 = espN417 := by
  decide +kernel

-- ley-de-creacion-del-canton-puerto-lopez · disposicion-transitoria
noncomputable def n418 : List Nat := [1000, 2000]
noncomputable def espN418 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num418 : analizaNum true n418 = espN418 := by
  decide +kernel

-- ley-de-creacion-del-canton-puerto-quito · articulo
noncomputable def n419 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN419 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num419 : analizaNum true n419 = espN419 := by
  decide +kernel

-- ley-de-creacion-del-canton-puerto-quito · disposicion-transitoria
noncomputable def n420 : List Nat := [1000, 2000]
noncomputable def espN420 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num420 : analizaNum true n420 = espN420 := by
  decide +kernel

-- ley-de-creacion-del-canton-quinsaloma · articulo
noncomputable def n421 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN421 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num421 : analizaNum true n421 = espN421 := by
  decide +kernel

-- ley-de-creacion-del-canton-quinsaloma · disposicion-final
noncomputable def n422 : List Nat := [1000]
noncomputable def espN422 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num422 : analizaNum true n422 = espN422 := by
  decide +kernel

-- ley-de-creacion-del-canton-quinsaloma · disposicion-transitoria
noncomputable def n423 : List Nat := [1000, 2000]
noncomputable def espN423 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num423 : analizaNum true n423 = espN423 := by
  decide +kernel

-- ley-de-creacion-del-canton-rioverde · articulo
noncomputable def n424 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN424 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num424 : analizaNum true n424 = espN424 := by
  decide +kernel

-- ley-de-creacion-del-canton-rioverde · disposicion-transitoria
noncomputable def n425 : List Nat := [1000, 2000]
noncomputable def espN425 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num425 : analizaNum true n425 = espN425 := by
  decide +kernel

-- ley-de-creacion-del-canton-san-fernando · articulo
noncomputable def n426 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN426 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num426 : analizaNum true n426 = espN426 := by
  decide +kernel

-- ley-de-creacion-del-canton-san-fernando · disposicion-transitoria
noncomputable def n427 : List Nat := [1000]
noncomputable def espN427 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num427 : analizaNum true n427 = espN427 := by
  decide +kernel

-- ley-de-creacion-del-canton-san-juan-bosco · articulo
noncomputable def n428 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN428 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num428 : analizaNum true n428 = espN428 := by
  decide +kernel

-- ley-de-creacion-del-canton-san-juan-bosco · disposicion-transitoria
noncomputable def n429 : List Nat := [1000, 2000]
noncomputable def espN429 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num429 : analizaNum true n429 = espN429 := by
  decide +kernel

-- ley-de-creacion-del-canton-san-miguel-de-los-bancos · articulo
noncomputable def n430 : List Nat := [1000, 2000, 3000, 4000, 5000]
noncomputable def espN430 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num430 : analizaNum true n430 = espN430 := by
  decide +kernel

-- ley-de-creacion-del-canton-san-miguel-de-los-bancos · disposicion-transitoria
noncomputable def n431 : List Nat := [1000, 2000]
noncomputable def espN431 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num431 : analizaNum true n431 = espN431 := by
  decide +kernel

-- ley-de-creacion-del-canton-san-miguel-de-los-bancos · innumerado:5
noncomputable def n432 : List Nat := [1000, 2000, 3000]
noncomputable def espN432 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num432 : analizaNum false n432 = espN432 := by
  decide +kernel

-- ley-de-creacion-del-canton-san-pedro-de-huaca · articulo
noncomputable def n433 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN433 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num433 : analizaNum true n433 = espN433 := by
  decide +kernel

-- ley-de-creacion-del-canton-san-pedro-de-huaca · disposicion-transitoria
noncomputable def n434 : List Nat := [1000, 2000]
noncomputable def espN434 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num434 : analizaNum true n434 = espN434 := by
  decide +kernel

-- ley-de-creacion-del-canton-san-vicente · articulo
noncomputable def n435 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN435 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num435 : analizaNum true n435 = espN435 := by
  decide +kernel

-- ley-de-creacion-del-canton-san-vicente · disposicion-transitoria
noncomputable def n436 : List Nat := [1000, 2000, 3000]
noncomputable def espN436 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num436 : analizaNum true n436 = espN436 := by
  decide +kernel

-- ley-de-creacion-del-canton-santa-clara · articulo
noncomputable def n437 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN437 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num437 : analizaNum true n437 = espN437 := by
  decide +kernel

-- ley-de-creacion-del-canton-santa-clara · disposicion-transitoria
noncomputable def n438 : List Nat := [1000, 2000]
noncomputable def espN438 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num438 : analizaNum true n438 = espN438 := by
  decide +kernel

-- ley-de-creacion-del-canton-santa-lucia-lcc-santa-lucia · articulo
noncomputable def n439 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN439 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num439 : analizaNum true n439 = espN439 := by
  decide +kernel

-- ley-de-creacion-del-canton-santa-lucia-lcc-santa-lucia · disposicion-transitoria
noncomputable def n440 : List Nat := [1000]
noncomputable def espN440 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num440 : analizaNum true n440 = espN440 := by
  decide +kernel

-- ley-de-creacion-del-canton-sevilla-de-oro · articulo
noncomputable def n441 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN441 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num441 : analizaNum true n441 = espN441 := by
  decide +kernel

-- ley-de-creacion-del-canton-sevilla-de-oro · disposicion-transitoria
noncomputable def n442 : List Nat := [1000, 2000]
noncomputable def espN442 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num442 : analizaNum true n442 = espN442 := by
  decide +kernel

-- ley-de-creacion-del-canton-shushufindi-central · articulo
noncomputable def n443 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN443 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num443 : analizaNum true n443 = espN443 := by
  decide +kernel

-- ley-de-creacion-del-canton-shushufindi-central · disposicion-transitoria
noncomputable def n444 : List Nat := [1000]
noncomputable def espN444 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num444 : analizaNum true n444 = espN444 := by
  decide +kernel

-- ley-de-creacion-del-canton-sigchos · articulo
noncomputable def n445 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN445 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num445 : analizaNum true n445 = espN445 := by
  decide +kernel

-- ley-de-creacion-del-canton-sigchos · disposicion-transitoria
noncomputable def n446 : List Nat := [1000, 2000]
noncomputable def espN446 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num446 : analizaNum true n446 = espN446 := by
  decide +kernel

-- ley-de-creacion-del-canton-simon-bolivar-lcc-simon-bolivar · articulo
noncomputable def n447 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN447 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num447 : analizaNum true n447 = espN447 := by
  decide +kernel

-- ley-de-creacion-del-canton-simon-bolivar-lcc-simon-bolivar · disposicion-transitoria
noncomputable def n448 : List Nat := [1000, 2000]
noncomputable def espN448 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num448 : analizaNum true n448 = espN448 := by
  decide +kernel

-- ley-de-creacion-del-canton-suscal · articulo
noncomputable def n449 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN449 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num449 : analizaNum true n449 = espN449 := by
  decide +kernel

-- ley-de-creacion-del-canton-suscal · disposicion-transitoria
noncomputable def n450 : List Nat := [1000, 2000]
noncomputable def espN450 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num450 : analizaNum true n450 = espN450 := by
  decide +kernel

-- ley-de-creacion-del-canton-taisha · articulo
noncomputable def n451 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN451 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num451 : analizaNum true n451 = espN451 := by
  decide +kernel

-- ley-de-creacion-del-canton-taisha · disposicion-final
noncomputable def n452 : List Nat := [1000]
noncomputable def espN452 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num452 : analizaNum true n452 = espN452 := by
  decide +kernel

-- ley-de-creacion-del-canton-taisha · disposicion-transitoria
noncomputable def n453 : List Nat := [1000]
noncomputable def espN453 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num453 : analizaNum true n453 = espN453 := by
  decide +kernel

-- ley-de-creacion-del-canton-tisaleo · articulo
noncomputable def n454 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN454 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num454 : analizaNum true n454 = espN454 := by
  decide +kernel

-- ley-de-creacion-del-canton-tisaleo · disposicion-transitoria
noncomputable def n455 : List Nat := [1000, 2000]
noncomputable def espN455 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num455 : analizaNum true n455 = espN455 := by
  decide +kernel

-- ley-de-creacion-del-canton-tiwintza · articulo
noncomputable def n456 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN456 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num456 : analizaNum true n456 = espN456 := by
  decide +kernel

-- ley-de-creacion-del-canton-tiwintza · disposicion-final
noncomputable def n457 : List Nat := [1000]
noncomputable def espN457 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num457 : analizaNum true n457 = espN457 := by
  decide +kernel

-- ley-de-creacion-del-canton-tiwintza · disposicion-transitoria
noncomputable def n458 : List Nat := [1000, 2000]
noncomputable def espN458 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num458 : analizaNum true n458 = espN458 := by
  decide +kernel

-- ley-de-creacion-del-canton-valencia · articulo
noncomputable def n459 : List Nat := [1000, 2000, 3000]
noncomputable def espN459 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num459 : analizaNum true n459 = espN459 := by
  decide +kernel

-- ley-de-creacion-del-canton-valencia · disposicion-final
noncomputable def n460 : List Nat := [1000]
noncomputable def espN460 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num460 : analizaNum true n460 = espN460 := by
  decide +kernel

-- ley-de-creacion-del-canton-valencia · disposicion-transitoria
noncomputable def n461 : List Nat := [1000, 2000]
noncomputable def espN461 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num461 : analizaNum true n461 = espN461 := by
  decide +kernel

-- ley-de-creacion-del-comite-de-desarrollo-integral-de-la-provincia · articulo
noncomputable def n462 : List Nat := [1000, 2000, 3000, 4000, 5000, 6000]
noncomputable def espN462 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num462 : analizaNum true n462 = espN462 := by
  decide +kernel

-- ley-de-creacion-del-comite-de-desarrollo-integral-de-la-provincia · disposicion-final
noncomputable def n463 : List Nat := [1000]
noncomputable def espN463 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num463 : analizaNum true n463 = espN463 := by
  decide +kernel

-- ley-de-creacion-del-comite-interinstitucional-de-lucha-antituberc · articulo
noncomputable def n464 : List Nat := [1000, 2000, 3000, 4000, 5000]
noncomputable def espN464 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num464 : analizaNum true n464 = espN464 := by
  decide +kernel

-- ley-de-creacion-del-fondo-nacional-de-modernizacion-y-ampliacion · articulo
noncomputable def n465 : List Nat := [1000, 2000, 3000, 4000, 5000, 6000]
noncomputable def espN465 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num465 : analizaNum true n465 = espN465 := by
  decide +kernel

-- ley-de-creacion-del-fondo-nacional-para-la-nutricion-y-proteccion · articulo
noncomputable def n466 : List Nat := [1000, 2000, 3000, 4000, 5000]
noncomputable def espN466 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num466 : analizaNum true n466 = espN466 := by
  decide +kernel

-- ley-de-creacion-del-fondo-nacional-para-la-nutricion-y-proteccion · disposicion-final
noncomputable def n467 : List Nat := [1000]
noncomputable def espN467 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num467 : analizaNum true n467 = espN467 := by
  decide +kernel

-- ley-de-creacion-del-impuesto-para-la-vivienda-rural-de-interes-so · articulo
noncomputable def n468 : List Nat := [1000, 2000, 3000, 4000]
noncomputable def espN468 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num468 : analizaNum true n468 = espN468 := by
  decide +kernel

-- ley-de-creacion-del-impuesto-para-la-vivienda-rural-de-interes-so · disposicion-final
noncomputable def n469 : List Nat := [1000]
noncomputable def espN469 : InformeNum := { ordenada := true, duplicados := [], huecos := [] }
theorem num469 : analizaNum true n469 = espN469 := by
  decide +kernel

noncomputable def resumenN005 : ResumenNum :=
  resumenDeInformes [espN123, espN124, espN125, espN126, espN127, espN128, espN129, espN130, espN131, espN132, espN133, espN134, espN135, espN136, espN137, espN138, espN139, espN140, espN141, espN142, espN143, espN144, espN145, espN146, espN147, espN148, espN149, espN150, espN151, espN152, espN153, espN154, espN155, espN156, espN157, espN158, espN159, espN160, espN161, espN162, espN163, espN164, espN165, espN166, espN167, espN168, espN169, espN170, espN171, espN172, espN173, espN174, espN175, espN176, espN177, espN178, espN179, espN180, espN181, espN182, espN183, espN184, espN185, espN186, espN187, espN188, espN189, espN190, espN191, espN192, espN193, espN194, espN195, espN196, espN197, espN198, espN199, espN200, espN201, espN202, espN203, espN204, espN205, espN206, espN207, espN208, espN209, espN210, espN211, espN212, espN213, espN214, espN215, espN216, espN217, espN218, espN219, espN220, espN221, espN222, espN223, espN224, espN225, espN226, espN227, espN228, espN229, espN230, espN231, espN232, espN233, espN234, espN235, espN236, espN237, espN238, espN239, espN240, espN241, espN242, espN243, espN244, espN245, espN246, espN247, espN248, espN249, espN250, espN251, espN252, espN253, espN254, espN255, espN256, espN257, espN258, espN259, espN260, espN261, espN262, espN263, espN264, espN265, espN266, espN267, espN268, espN269, espN270, espN271, espN272, espN273, espN274, espN275, espN276, espN277, espN278, espN279, espN280, espN281, espN282, espN283, espN284, espN285, espN286, espN287, espN288, espN289, espN290, espN291, espN292, espN293, espN294, espN295, espN296, espN297, espN298, espN299, espN300, espN301, espN302, espN303, espN304, espN305, espN306, espN307, espN308, espN309, espN310, espN311, espN312, espN313, espN314, espN315, espN316, espN317, espN318, espN319, espN320, espN321, espN322, espN323, espN324, espN325, espN326, espN327, espN328, espN329, espN330, espN331, espN332, espN333, espN334, espN335, espN336, espN337, espN338, espN339, espN340, espN341, espN342, espN343, espN344, espN345, espN346, espN347, espN348, espN349, espN350, espN351, espN352, espN353, espN354, espN355, espN356, espN357, espN358, espN359, espN360, espN361, espN362, espN363, espN364, espN365, espN366, espN367, espN368, espN369, espN370, espN371, espN372, espN373, espN374, espN375, espN376, espN377, espN378, espN379, espN380, espN381, espN382, espN383, espN384, espN385, espN386, espN387, espN388, espN389, espN390, espN391, espN392, espN393, espN394, espN395, espN396, espN397, espN398, espN399, espN400, espN401, espN402, espN403, espN404, espN405, espN406, espN407, espN408, espN409, espN410, espN411, espN412, espN413, espN414, espN415, espN416, espN417, espN418, espN419, espN420, espN421, espN422, espN423, espN424, espN425, espN426, espN427, espN428, espN429, espN430, espN431, espN432, espN433, espN434, espN435, espN436, espN437, espN438, espN439, espN440, espN441, espN442, espN443, espN444, espN445, espN446, espN447, espN448, espN449, espN450, espN451, espN452, espN453, espN454, espN455, espN456, espN457, espN458, espN459, espN460, espN461, espN462, espN463, espN464, espN465, espN466, espN467, espN468, espN469]
theorem resumen_N005_exacto : resumenN005 = { series := 347, todasOrdenadas := true, seriesConDuplicados := 0, totalDuplicados := 0, seriesConHuecos := 3, totalTramosHuecos := 12 } := by
  decide +kernel

end LeyesEc.Integridad
