# Fase 7A — Pirámide de Kelsen (Art. 425 CRE), Grafo Estatal de 7 Relaciones (Art. 225 CRE), Constitución al 100 %, Modelo Bitemporal y 4 Pilares de Gobierno Completo

> **Aviso legal:** La única fuente jurídicamente vinculante en la República del Ecuador es el Registro Oficial (https://www.registroficial.gob.ec/).

## 1. Resumen ejecutivo certificado

| Componente Fase 7A | Métrica certificada | Verificación |
| --- | --- | --- |
| `LeyesEc.Jerarquia` (Art. 425 CRE + Bitemporal) | `9` peldaños exactos, `21` tipos de cuerpos normativos (Códigos Orgánicos/Ordinarios, `normaRegional`, DDHH, CAN, CC), `IntervaloBitemporal` (`tiempo_validez`, `tiempo_conocimiento`), `34` teoremas | Kernel Lean 4.36.0 (`0 sorry`, `0 axiom`, `0 native_decide`) |
| `LeyesEc.Instituciones` + `LeyesEc.Estado` (Grafo 7 Relaciones) | `197` instituciones (`98` activas + `99` extintas/subrogadas), `203` aristas bitemporales en las **7 relaciones** (`adscripcion`, `competencia`, `delegacion`, `control`, `coordinacion`, `jurisdiccion`, `sucesion`), `22` teoremas | Kernel Lean 4 + Z3 `5.5.0` (DAG `adscripcion`/`delegacion`/`sucesion`, 100 % bitemporal y límites EP/Agencias/PGE/Vicepresidencia) |
| `LeyesEc.Fase7.Constitucion100` | `507/507` unidades (**100 %**): `444` artículos + `63` disposiciones (`443` motor profundo + `64` principio rector Art. 11) | Biyección exacta contra `LeyesEc.Corpus.C05`, `0` unidades sin clasificar |
| 4 Pilares de Gobierno Completo (`Normativa/`, `Estado/`, `Finanzas/`, `Operacion/`) | Namespaces Lean 4 base (`LeyesEc.Normativa`, `LeyesEc.Estado`, `LeyesEc.Finanzas`, `LeyesEc.Operacion`) + contratos `Estado/esquema_grafo_7_relaciones.json` y `datos/README.md` (datos operativos fuera de `.lean`) | Kernel Lean 4.36.0 (`12` teoremas base + `3` pruebas sembradas negativas adicionales) |
| Cacería Z3 institucional y constitucional | `2` nuevos hallazgos demostrados en modelo formal (`IN7_01`, `CN7_01`) → acumulado **`189`** (`187` línea base: `21` primarios R.O./Asamblea/CC + `43` estatales limpios + `123` pendientes de cotejo primario; `+2` Fase 7A; `4` descartes `D7A_01`–`D7A_04`) | Z3 `5.5.0` + Kernel Lean 4 (`LeyesEc.Fase7.Hallazgos7A`) |
| Registros Canónicos Bitemporales (`fuentes/`) | `28` orígenes oficiales Peldaños `1`–`8` (incl. Santo Domingo cantonal y provincial) + `436` cuerpos en `registro_normas_bitemporal.json`, `0` marcas comerciales | Sondeo HTTP real (`19` disponibles al corte) + prefijo R2 inmutable `https://fuentes.intelemi.com/leyes-ec/` |
| Cobertura de verificación Lean 4 Fase 7A | `88` teoremas nuevos (`#print axioms` 100 %, `0` defs huérfanas) + `16` pruebas sembradas negativas | Acumulado repo: `4565` teoremas, `404` pruebas sembradas negativas |

## 2. Pirámide de Kelsen (`LeyesEc.Jerarquia`)

- Modela de forma exacta los **9 peldaños** del Art. 425 CRE (`constitucion`, `tratadoConvenioInternacional`, `leyOrganica`, `leyOrdinaria`, `normaRegionalOrdenanzaDistrital`, `decretoReglamento`, `ordenanza`, `acuerdoResolucion`, `actoDecisionPoderPublico`).
- Distingue **Códigos Orgánicos** (peldaño 3) frente a **Códigos Ordinarios** (peldaño 4) y demuestra en kernel `codigoOrganico_prevalece_sobre_codigoOrdinario` y `puente_corpus_art425_exacto` para todos los `TipoNorma` del corpus.
- Formaliza el motor `resolverAntinomia` integrando: expulsión/modulación vinculante de la Corte Constitucional (Art. 436), reserva de ley y reserva tributaria (Arts. 132, 133 y 301), principio de competencia (Art. 425 inc. 3 + Arts. 261–267), bloque de constitucionalidad / DDHH más favorables (Art. 424 inc. 2), preeminencia comunitaria CAN, `lex superior`, `lex specialis` y `lex posterior`.

## 3. Arquitectura Institucional del Estado (`LeyesEc.Instituciones` y `fuentes/instituciones_estado.json`)

- **5 Funciones del Estado:** Legislativa (`3`), Ejecutiva (`35` incl. Presidencia, Vicepresidencia, Ministerios rectores, Secretarías, 18 Agencias/Servicios Adscritos, FFAA y Policía Nacional), Judicial y Justicia Indígena (`8`), Transparencia y Control Social (`9` incl. CPCCS, CGE, Defensoría del Pueblo y 6 Superintendencias), Electoral (`2`).
- **Órganos Constitucionales Autónomos Especiales:** Corte Constitucional, Procuraduría General del Estado, JPRM, JPRF, Banco Central del Ecuador y Consejos Nacionales para la Igualdad (`6`).
- **GADs y Regímenes Especiales (`11`):** Regiones Autónomas, 24 GADs Provinciales (con **GAD Provincial de Santo Domingo de los Tsáchilas** explícito), DMQ Quito, 221 GADs Cantonales (con **GAD Municipal de Santo Domingo**, Guayaquil y Cuenca explícitos), Juntas Parroquiales Rurales, CGREG Galápagos y CTI.
- **Empresas Públicas (`13`):** Función Ejecutiva (`6`: EP Petroecuador, CELEC EP, CNEL EP, CNT EP, FLOPEC EP, ENAMI EP), GADs (`6`: EPMAPS, EPMMOP, **EMAPA-SD**, **EPMT-SD**, ETAPA EP, SEGURA EP) y Universidades Públicas (`1`). Verificado en kernel: **0 potestad normativa en peldaños 1–7, 0 potestad tributaria ni sancionatoria legal**.
- **Entes especializados:** Seguridad Social (`4`: IESS, BIESS, ISSFA, ISSPOL), Banca Pública (`4`: CFN, BanEcuador, BDE, CONAFIPS), Educación Superior Pública (`3`: Universidades Públicas Art. 355, CES, CACES).
- **Entidades extintas / fusionadas / subrogadas (`99`):** 100 % integradas desde `lean/datos/instituciones_suprimidas.json` (`89` `subrogacionExpresa`, `8` `subrogacionParcial`, `2` `vacioSubrogacion`: `extinta-fondo-de-solidaridad` y `extinta-inecel`).

## 4. Constitución de la República del Ecuador al 100 % (`LeyesEc.Fase7.Constitucion100`)

- Biyección exacta verificada en el kernel de Lean 4 contra `LeyesEc.Corpus.C05.«constitucion-de-la-republica-del-ecuador»`: **`507 / 507` unidades vigentes (100 %)**, `0` unidades sin clasificar.
- **`443` unidades** vinculadas a motores ejecutables profundos (`ConstitucionMotores.lean`) que cubren Títulos I–IX + Disposiciones y Régimen de Transición (`28` reglas registradas), integrados con `LeyesEc.Jerarquia` y `LeyesEc.Instituciones`.
- **`64` unidades** puramente declarativas/programáticas tipadas explícitamente como `PrincipioRectorConstitucional` con aplicación directa, interpretación pro-persona y no regresividad (Art. 11 nums. 3, 5 y 8 CRE).
- El módulo congelado `LeyesEc.Ejecutable.A5.ConstitucionLofl` se mantiene intacto con `0` bytes modificados.

## 5. Nuevos hallazgos certificados por Z3 + Lean 4 (Fase 7A)

1. **`CN7_01` (`P0-critico` — Contradicción constitucional fiscal, remisión intra-artículo rota y entidad extinta):**
   - Normas: `ley-para-la-reforma-de-las-finanzas-publicas:art-58` (peldaño 4 vigente) vs. `constitucion-de-la-republica-del-ecuador:art-271`, `art-315`, `disposicion-transitoria-trigesima` (peldaño 1) y `codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion:art-192` (peldaño 3).
   - Prueba formal: Z3 `UNSAT` + teorema constructivo en kernel `f7a_CN7_01_choque_aritmetico_art271_insatisfacible` (`P0=100, P1=100, NP0=100, NP1=200` → Art. 271 CRE exige `GAD1 >= 25` mientras art. 58 impone `GAD1 <= 20`), remisión interna rota al «inciso quinto» teniendo solo 3 incisos (`3 < 5`), y atribución de utilidades al extinto Fondo de Solidaridad (`vacioSubrogacion`).
2. **`IN7_01` (`P1-alto` — Atribución exclusiva sancionatoria y de servidumbres a entidad extinta sin subrogación):**
   - Normas: `ley-para-la-constitucion-de-gravamenes-y-derechos-tendientes-a-ob:art-4` y `art-8` (peldaño 4 vigente) vs. `ley-organica-del-servicio-publico-de-energia-electrica:art-86` y `disposicion-derogatoria-unica` (peldaño 3).
   - Prueba formal: Z3 `UNSAT` + teorema en kernel `f7a_IN7_01_certificado` sobre `extinta-inecel` (`vacioSubrogacion`, extinguido en 1999) con potestad exclusiva de declaratoria forzosa y multa en sucres por su Gerente General, sin derogación expresa en la LOSPEE.

### Descartes documentados (0 falsos positivos)

- `D7A_01`: `LOCGE:art-2` inc. 2 vs. `CRE:art-211` (armonización legal expresa sobre bancos privados con participación estatal sin fondos PGE, manteniendo control sobre accionistas públicos).
- `D7A_02`: `LAM:art-42` / `LOPGE:art-11` vs. `CRE:art-422` (cláusula expresa de subordinación constitucional).
- `D7A_03`: `Ley de Cooperación CPI:art-14` vs. `CRE:art-77 num. 1` (orden judicial previa bajo Estatuto de Roma, distinto de flagrancia sin orden judicial).
- `D7A_04`: `Ley Orgánica de Extradición:disposicion-general-segunda` vs. `CRE:art-77 num. 9` (conformidad exacta de plazos de 6 meses y 1 año).

## 6. Registro Canónico de Fuentes Oficiales (`fuentes/registro_fuentes.json`)

- Registra `28` orígenes oficiales verificados (Peldaños `1`–`8`), incluyendo Registro Oficial, Asamblea Nacional, Archivo Legislativo, Presidencia, Corte Constitucional (`esacc` y buscador), Corte Nacional de Justicia, Comunidad Andina, OEA (CADH), OIT (NORMLEX), 12 reguladores nacionales (SRI, IESS, MDT, SERCOP, SENAE, JPRF, JPRM, SuperCías, SuperBancos, SEPS, ARCOTEL, ARCSA) y GADs prioritarios (Quito, Guayaquil, Cuenca, **Santo Domingo cantonal** `https://www.santodomingo.gob.ec/` y **Santo Domingo provincial** `https://www.gptsachila.gob.ec/`).
- Sondeo HTTP ejecutado al `2026-12-15T07:28:25Z` con prefijo espejo R2 `https://fuentes.intelemi.com/leyes-ec/` y política de `0` marcas comerciales.
