# Pilar 2 — `Estado/` (Grafo Bitemporal de 7 Relaciones + Piloto Santo Domingo)

Formalización en **Lean 4.36.0** + **Z3 5.5.0** de la arquitectura institucional del Sector Público ecuatoriano (Art. 225 CRE, Art. 226 CRE, Arts. 261–267 CRE, COOTAD, LOEP):

- **Especificaciones Lean 4 (`lean/LeyesEc/`):**
  - `LeyesEc.Instituciones` (`197` instituciones base y `203` aristas bitemporales).
  - `LeyesEc.Estado.GrafoEstatal`: grafo tipado bitemporal de 7 relaciones (`adscripcion`, `competencia`, `delegacion`, `control`, `coordinacion`, `jurisdiccion`, `sucesion`), principio de legalidad Art. 226 CRE, exclusividad territorial Arts. 261/263/264 CRE, detección formal de duplicidades funcionales, vacíos de competencia, choques Ministerios/EPs/GADs, cadenas de delegación inválidas e integridad territorial DPA MEF vs. INEC.
  - `LeyesEc.Estado.PilotoSantoDomingo`: ecosistema completo de la Provincia `23` (`52` entidades activas, `8` Empresas Públicas GAD) verificado en los 3 dominios operativos: **uso y gestión del suelo**, **vialidad** (estatal vs. provincial rural vs. urbana) y **servicios públicos** (agua potable/saneamiento y tránsito).
  - `Estado/esquema_grafo_7_relaciones.json`: contrato formal del grafo bitemporal.
- **Snapshots oficiales reales fuera de `.lean` (`datos/estado/`):**
  - `datos/estado/catalogo_sector_publico.json`: `3.140` entidades MEF eSIGEF (`528` UDAFs + `2.612` EODs; `55` EPs nacionales, `276` EPs GADs) + `557` API GOB.EC.
  - `datos/estado/dpa_inec.json`: Clasificador Geográfico Estadístico INEC 2026 (`24` provincias constitucionales, `223` cantones constitucionales, `1.051` parroquias).
  - `datos/estado/piloto_santo_domingo.json`: `52` entidades activas en Santo Domingo y La Concordia.
- **Hallazgo real certificado:** `G7C_01` (`P1-alto`) — `6` entidades de La Concordia codificadas en `08/0808` (Esmeraldas) en MEF eSIGEF agosto 2026 frente a `23/2302` (Santo Domingo) en INEC DPA 2026.
