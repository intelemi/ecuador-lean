#!/usr/bin/env python3
"""Generador determinista de la taxonomía y jerarquía completa de Instituciones del Estado
Ecuatoriano (Art. 225 CRE) en JSON (`fuentes/instituciones_estado.json`) y Lean 4.36.0
(`lean/LeyesEc/Instituciones.lean`).

Integra:
  1. Las 5 Funciones del Estado (Legislativa, Ejecutiva, Judicial y Justicia Indígena,
     Transparencia y Control Social, Electoral).
  2. Órganos Constitucionales Autónomos Especiales (Corte Constitucional Art. 429,
     Procuraduría General del Estado Art. 235, JPRM/JPRF y Banco Central Art. 303).
  3. GADs y Regímenes Especiales (Art. 238 CRE + COOTAD): Regiones Autónomas,
     24 Gobiernos Provinciales (incl. Santo Domingo de los Tsáchilas), Distritos
     Metropolitanos (Quito), 221 Gobiernos Municipales/Cantonales (incl. Santo Domingo,
     Guayaquil, Cuenca), Juntas Parroquiales Rurales, CGREG Galápagos y CTI.
  4. Empresas Públicas (Art. 315 CRE + LOEP) por nivel creador (Función Ejecutiva,
     GADs incl. EMAPA-SD y EPMT-SD, Universidades Públicas), con límites normativos
     verificados en kernel (sin potestad legislativa ni tributaria).
  5. Entes públicos especializados (Seguridad Social: IESS, BIESS, ISSFA, ISSPOL;
     Banca Pública: CFN, BanEcuador, BDE, CONAFIPS; Educación Superior Pública:
     Universidades y Escuelas Politécnicas Públicas Art. 355, CES, CACES; Consejos
     Nacionales para la Igualdad Art. 156).
  6. Las 99 entidades extintas, fusionadas o subrogadas de `lean/datos/instituciones_suprimidas.json`
     con mapeo tipado de subrogación expresa, parcial o vacío de subrogación.

Uso:
  python3 -O scripts/generar_instituciones_estado.py
  python3 -O scripts/generar_instituciones_estado.py --verificar
"""
from __future__ import annotations

import argparse
import collections
import hashlib
import json
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent


def check_req(cond: bool, msg: str) -> None:
    if not cond:
        raise RuntimeError(f"ERROR generar_instituciones_estado: {msg}")


def q(s: str) -> str:
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n").replace("\r", "") + '"'


# Catálogo canónico de instituciones activas del Sector Público ecuatoriano (Art. 225 CRE).
# Campos:
#   id, nombre, sigla, art225, funcion, tipo, nivel_competencia, base_constitucional,
#   ambito_territorial, superior_id (o None), relacion_superior (o None), url_oficial (o None)
INSTITUCIONES_ACTIVAS: list[dict] = [
    # ------------------------------------------------------------------
    # 1. FUNCIÓN LEGISLATIVA (Art. 118-140 CRE)
    # ------------------------------------------------------------------
    {
        "id": "asamblea-nacional",
        "nombre": "Asamblea Nacional de la República del Ecuador",
        "sigla": "AN",
        "art225": "num1_organismosDependenciasFunciones",
        "funcion": "legislativa",
        "tipo": "organoLegislativo",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 118-140, 225 num. 1",
        "ambito_territorial": "nacional",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": "https://www.asambleanacional.gob.ec/",
    },
    {
        "id": "cal-asamblea",
        "nombre": "Consejo de Administración Legislativa",
        "sigla": "CAL",
        "art225": "num1_organismosDependenciasFunciones",
        "funcion": "legislativa",
        "tipo": "organoInternoLegislativo",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Art. 121; LOFL Art. 14",
        "ambito_territorial": "nacional",
        "superior_id": "asamblea-nacional",
        "relacion_superior": "dependenciaJerarquica",
        "url_oficial": "https://www.asambleanacional.gob.ec/",
    },
    {
        "id": "comisiones-especializadas-asamblea",
        "nombre": "Comisiones Especializadas Permanentes de la Asamblea Nacional",
        "sigla": "CEP-AN",
        "art225": "num1_organismosDependenciasFunciones",
        "funcion": "legislativa",
        "tipo": "organoInternoLegislativo",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Art. 126; LOFL Art. 21",
        "ambito_territorial": "nacional",
        "superior_id": "asamblea-nacional",
        "relacion_superior": "dependenciaJerarquica",
        "url_oficial": "https://www.asambleanacional.gob.ec/",
    },
    # ------------------------------------------------------------------
    # 2. FUNCIÓN EJECUTIVA (Art. 141-166 CRE)
    # ------------------------------------------------------------------
    {
        "id": "presidencia-republica",
        "nombre": "Presidencia de la República del Ecuador",
        "sigla": "PR",
        "art225": "num1_organismosDependenciasFunciones",
        "funcion": "ejecutiva",
        "tipo": "presidenciaRepublica",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 141, 147, 225 num. 1",
        "ambito_territorial": "nacional",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": "https://www.presidencia.gob.ec/",
    },
    {
        "id": "vicepresidencia-republica",
        "nombre": "Vicepresidencia de la República del Ecuador",
        "sigla": "VPR",
        "art225": "num1_organismosDependenciasFunciones",
        "funcion": "ejecutiva",
        "tipo": "vicepresidenciaRepublica",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 149-150",
        "ambito_territorial": "nacional",
        "superior_id": "presidencia-republica",
        "relacion_superior": "dependenciaJerarquica",
        "url_oficial": "https://www.vicepresidencia.gob.ec/",
    },
    # Ministerios de Estado (estructura vigente consolidada + rectores sectoriales)
    {
        "id": "ministerio-gobierno",
        "nombre": "Ministerio de Gobierno",
        "sigla": "MDG",
        "art225": "num1_organismosDependenciasFunciones",
        "funcion": "ejecutiva",
        "tipo": "ministerioRector",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 151, 154",
        "ambito_territorial": "nacional",
        "superior_id": "presidencia-republica",
        "relacion_superior": "dependenciaJerarquica",
        "url_oficial": "https://www.ministeriodegobierno.gob.ec/",
    },
    {
        "id": "ministerio-interior",
        "nombre": "Ministerio del Interior",
        "sigla": "MDI",
        "art225": "num1_organismosDependenciasFunciones",
        "funcion": "ejecutiva",
        "tipo": "ministerioRector",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 151, 154, 158",
        "ambito_territorial": "nacional",
        "superior_id": "presidencia-republica",
        "relacion_superior": "dependenciaJerarquica",
        "url_oficial": "https://www.ministeriodelinterior.gob.ec/",
    },
    {
        "id": "ministerio-defensa-nacional",
        "nombre": "Ministerio de Defensa Nacional",
        "sigla": "MIDENA",
        "art225": "num1_organismosDependenciasFunciones",
        "funcion": "ejecutiva",
        "tipo": "ministerioRector",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 151, 154, 158, 261 num. 1",
        "ambito_territorial": "nacional",
        "superior_id": "presidencia-republica",
        "relacion_superior": "dependenciaJerarquica",
        "url_oficial": "https://www.defensa.gob.ec/",
    },
    {
        "id": "ministerio-relaciones-exteriores",
        "nombre": "Ministerio de Relaciones Exteriores y Movilidad Humana",
        "sigla": "MREMH",
        "art225": "num1_organismosDependenciasFunciones",
        "funcion": "ejecutiva",
        "tipo": "ministerioRector",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 151, 154, 261 num. 2, 416",
        "ambito_territorial": "nacional",
        "superior_id": "presidencia-republica",
        "relacion_superior": "dependenciaJerarquica",
        "url_oficial": "https://www.cancilleria.gob.ec/",
    },
    {
        "id": "ministerio-desarrollo-economico-productivo",
        "nombre": "Ministerio de Desarrollo Económico y Productivo (rector de finanzas públicas, producción, agricultura y comercio)",
        "sigla": "MDEP",
        "art225": "num1_organismosDependenciasFunciones",
        "funcion": "ejecutiva",
        "tipo": "ministerioRector",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 151, 154, 286-299; COPLAFIP",
        "ambito_territorial": "nacional",
        "superior_id": "presidencia-republica",
        "relacion_superior": "dependenciaJerarquica",
        "url_oficial": "https://www.finanzas.gob.ec/",
    },
    {
        "id": "ministerio-trabajo-desarrollo-humano",
        "nombre": "Ministerio de Trabajo y Desarrollo Humano (rector laboral e inclusión social)",
        "sigla": "MTDH",
        "art225": "num1_organismosDependenciasFunciones",
        "funcion": "ejecutiva",
        "tipo": "ministerioRector",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 151, 154, 325-333; LOSEP; CT",
        "ambito_territorial": "nacional",
        "superior_id": "presidencia-republica",
        "relacion_superior": "dependenciaJerarquica",
        "url_oficial": "https://www.trabajo.gob.ec/",
    },
    {
        "id": "ministerio-salud-publica",
        "nombre": "Ministerio de Salud Pública",
        "sigla": "MSP",
        "art225": "num1_organismosDependenciasFunciones",
        "funcion": "ejecutiva",
        "tipo": "ministerioRector",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 151, 154, 358-366",
        "ambito_territorial": "nacional",
        "superior_id": "presidencia-republica",
        "relacion_superior": "dependenciaJerarquica",
        "url_oficial": "https://www.salud.gob.ec/",
    },
    {
        "id": "ministerio-educacion-deporte-cultura",
        "nombre": "Ministerio de Educación, Deporte y Cultura (rector educativo, superior, cultural y deportivo)",
        "sigla": "MEDC",
        "art225": "num1_organismosDependenciasFunciones",
        "funcion": "ejecutiva",
        "tipo": "ministerioRector",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 151, 154, 343-357, 377-383",
        "ambito_territorial": "nacional",
        "superior_id": "presidencia-republica",
        "relacion_superior": "dependenciaJerarquica",
        "url_oficial": "https://educacion.gob.ec/",
    },
    {
        "id": "ministerio-ambiente-energia",
        "nombre": "Ministerio de Ambiente y Energía (rector ambiental, hídrico, eléctrico, minero e hidrocarburífero)",
        "sigla": "MAE",
        "art225": "num1_organismosDependenciasFunciones",
        "funcion": "ejecutiva",
        "tipo": "ministerioRector",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 151, 154, 313, 395-415",
        "ambito_territorial": "nacional",
        "superior_id": "presidencia-republica",
        "relacion_superior": "dependenciaJerarquica",
        "url_oficial": "https://www.ambiente.gob.ec/",
    },
    {
        "id": "ministerio-infraestructura-tecnologia",
        "nombre": "Ministerio de Infraestructura y Tecnología (rector de transporte, obras públicas, vivienda y telecomunicaciones)",
        "sigla": "MIT",
        "art225": "num1_organismosDependenciasFunciones",
        "funcion": "ejecutiva",
        "tipo": "ministerioRector",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 151, 154, 261 num. 10, 313",
        "ambito_territorial": "nacional",
        "superior_id": "presidencia-republica",
        "relacion_superior": "dependenciaJerarquica",
        "url_oficial": "https://www.obraspublicas.gob.ec/",
    },
    # Secretarías Nacionales y Órganos de Presidencia
    {
        "id": "secretaria-general-administracion-publica",
        "nombre": "Secretaría General de la Administración Pública, Planificación y Gabinete",
        "sigla": "SGAPPG",
        "art225": "num1_organismosDependenciasFunciones",
        "funcion": "ejecutiva",
        "tipo": "secretariaNacional",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 147 num. 5, 279-280",
        "ambito_territorial": "nacional",
        "superior_id": "presidencia-republica",
        "relacion_superior": "dependenciaJerarquica",
        "url_oficial": "https://www.planificacion.gob.ec/",
    },
    {
        "id": "secretaria-juridica-presidencia",
        "nombre": "Secretaría General Jurídica de la Presidencia",
        "sigla": "SGJP",
        "art225": "num1_organismosDependenciasFunciones",
        "funcion": "ejecutiva",
        "tipo": "secretariaNacional",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Art. 147 num. 5",
        "ambito_territorial": "nacional",
        "superior_id": "presidencia-republica",
        "relacion_superior": "dependenciaJerarquica",
        "url_oficial": "https://www.presidencia.gob.ec/",
    },
    {
        "id": "secretaria-gestion-riesgos",
        "nombre": "Secretaría Nacional de Gestión de Riesgos",
        "sigla": "SNGR",
        "art225": "num1_organismosDependenciasFunciones",
        "funcion": "ejecutiva",
        "tipo": "secretariaNacional",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 389-390",
        "ambito_territorial": "nacional",
        "superior_id": "presidencia-republica",
        "relacion_superior": "dependenciaJerarquica",
        "url_oficial": "https://www.gestionderiesgos.gob.ec/",
    },
    # Entidades Adscritas, Servicios Nacionales y Agencias de Regulación y Control
    {
        "id": "sri",
        "nombre": "Servicio de Rentas Internas",
        "sigla": "SRI",
        "art225": "num3_organismosEntidadesCreadosPorConstitucionOLey",
        "funcion": "ejecutiva",
        "tipo": "entidadAdscritaAgencia",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 225 num. 3, 300-301; Ley de Creación del SRI",
        "ambito_territorial": "nacional",
        "superior_id": "ministerio-desarrollo-economico-productivo",
        "relacion_superior": "rectoriaSectorial",
        "url_oficial": "https://www.sri.gob.ec/",
    },
    {
        "id": "senae",
        "nombre": "Servicio Nacional de Aduana del Ecuador",
        "sigla": "SENAE",
        "art225": "num3_organismosEntidadesCreadosPorConstitucionOLey",
        "funcion": "ejecutiva",
        "tipo": "entidadAdscritaAgencia",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 225 num. 3, 261 num. 5; COPCI Art. 212",
        "ambito_territorial": "nacional",
        "superior_id": "ministerio-desarrollo-economico-productivo",
        "relacion_superior": "adscripcion",
        "url_oficial": "https://www.aduana.gob.ec/",
    },
    {
        "id": "sercop",
        "nombre": "Servicio Nacional de Contratación Pública",
        "sigla": "SERCOP",
        "art225": "num3_organismosEntidadesCreadosPorConstitucionOLey",
        "funcion": "ejecutiva",
        "tipo": "entidadAdscritaAgencia",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 225 num. 3, 288; LOSNCP Art. 10",
        "ambito_territorial": "nacional",
        "superior_id": "presidencia-republica",
        "relacion_superior": "adscripcion",
        "url_oficial": "https://portal.compraspublicas.gob.ec/",
    },
    {
        "id": "arcsa",
        "nombre": "Agencia Nacional de Regulación, Control y Vigilancia Sanitaria",
        "sigla": "ARCSA",
        "art225": "num3_organismosEntidadesCreadosPorConstitucionOLey",
        "funcion": "ejecutiva",
        "tipo": "entidadAdscritaAgencia",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 225 num. 3, 361",
        "ambito_territorial": "nacional",
        "superior_id": "ministerio-salud-publica",
        "relacion_superior": "adscripcion",
        "url_oficial": "https://www.controlsanitario.gob.ec/",
    },
    {
        "id": "arcotel",
        "nombre": "Agencia de Regulación y Control de las Telecomunicaciones",
        "sigla": "ARCOTEL",
        "art225": "num3_organismosEntidadesCreadosPorConstitucionOLey",
        "funcion": "ejecutiva",
        "tipo": "entidadAdscritaAgencia",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 225 num. 3, 313-314; LOT Art. 142",
        "ambito_territorial": "nacional",
        "superior_id": "ministerio-infraestructura-tecnologia",
        "relacion_superior": "adscripcion",
        "url_oficial": "https://www.arcotel.gob.ec/",
    },
    {
        "id": "arcernnr",
        "nombre": "Agencia de Regulación y Control de Energía y Recursos Naturales No Renovables",
        "sigla": "ARCERNNR",
        "art225": "num3_organismosEntidadesCreadosPorConstitucionOLey",
        "funcion": "ejecutiva",
        "tipo": "entidadAdscritaAgencia",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 225 num. 3, 313-314; D.E. 1036",
        "ambito_territorial": "nacional",
        "superior_id": "ministerio-ambiente-energia",
        "relacion_superior": "adscripcion",
        "url_oficial": "https://www.controlrecursosyenergia.gob.ec/",
    },
    {
        "id": "ant",
        "nombre": "Agencia Nacional de Regulación y Control del Transporte Terrestre, Tránsito y Seguridad Vial",
        "sigla": "ANT",
        "art225": "num3_organismosEntidadesCreadosPorConstitucionOLey",
        "funcion": "ejecutiva",
        "tipo": "entidadAdscritaAgencia",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Art. 225 num. 3; LOTTTSV Art. 16",
        "ambito_territorial": "nacional",
        "superior_id": "ministerio-infraestructura-tecnologia",
        "relacion_superior": "adscripcion",
        "url_oficial": "https://www.ant.gob.ec/",
    },
    {
        "id": "cte",
        "nombre": "Comisión de Tránsito del Ecuador",
        "sigla": "CTE",
        "art225": "num3_organismosEntidadesCreadosPorConstitucionOLey",
        "funcion": "ejecutiva",
        "tipo": "entidadAdscritaAgencia",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Art. 225 num. 3; LOTTTSV Disp. Gen. 26",
        "ambito_territorial": "nacional",
        "superior_id": "ministerio-infraestructura-tecnologia",
        "relacion_superior": "adscripcion",
        "url_oficial": "https://www.comisiontransito.gob.ec/",
    },
    {
        "id": "dinardap",
        "nombre": "Dirección Nacional de Registros Públicos",
        "sigla": "DINARP",
        "art225": "num3_organismosEntidadesCreadosPorConstitucionOLey",
        "funcion": "ejecutiva",
        "tipo": "entidadAdscritaAgencia",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Art. 225 num. 3; Ley Orgánica del Sistema Nacional de Registros Públicos",
        "ambito_territorial": "nacional",
        "superior_id": "ministerio-infraestructura-tecnologia",
        "relacion_superior": "adscripcion",
        "url_oficial": "https://www.registrospublicos.gob.ec/",
    },
    {
        "id": "senadi",
        "nombre": "Servicio Nacional de Derechos Intelectuales",
        "sigla": "SENADI",
        "art225": "num3_organismosEntidadesCreadosPorConstitucionOLey",
        "funcion": "ejecutiva",
        "tipo": "entidadAdscritaAgencia",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Art. 225 num. 3; COESCCI",
        "ambito_territorial": "nacional",
        "superior_id": "ministerio-educacion-deporte-cultura",
        "relacion_superior": "adscripcion",
        "url_oficial": "https://www.derechosintelectuales.gob.ec/",
    },
    {
        "id": "inen",
        "nombre": "Servicio Ecuatoriano de Normalización",
        "sigla": "INEN",
        "art225": "num3_organismosEntidadesCreadosPorConstitucionOLey",
        "funcion": "ejecutiva",
        "tipo": "entidadAdscritaAgencia",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Art. 225 num. 3; Ley del Sistema Ecuatoriano de la Calidad",
        "ambito_territorial": "nacional",
        "superior_id": "ministerio-desarrollo-economico-productivo",
        "relacion_superior": "adscripcion",
        "url_oficial": "https://www.normalizacion.gob.ec/",
    },
    {
        "id": "inec",
        "nombre": "Instituto Nacional de Estadística y Censos",
        "sigla": "INEC",
        "art225": "num3_organismosEntidadesCreadosPorConstitucionOLey",
        "funcion": "ejecutiva",
        "tipo": "entidadAdscritaAgencia",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Art. 225 num. 3; Ley de Estadística",
        "ambito_territorial": "nacional",
        "superior_id": "secretaria-general-administracion-publica",
        "relacion_superior": "adscripcion",
        "url_oficial": "https://www.ecuadorencifras.gob.ec/",
    },
    {
        "id": "agrocalidad",
        "nombre": "Agencia de Regulación y Control Fito y Zoosanitario",
        "sigla": "AGROCALIDAD",
        "art225": "num3_organismosEntidadesCreadosPorConstitucionOLey",
        "funcion": "ejecutiva",
        "tipo": "entidadAdscritaAgencia",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Art. 225 num. 3; Ley Orgánica de Sanidad Agropecuaria",
        "ambito_territorial": "nacional",
        "superior_id": "ministerio-desarrollo-economico-productivo",
        "relacion_superior": "adscripcion",
        "url_oficial": "https://www.agrocalidad.gob.ec/",
    },
    {
        "id": "uafe",
        "nombre": "Unidad de Análisis Financiero y Económico",
        "sigla": "UAFE",
        "art225": "num3_organismosEntidadesCreadosPorConstitucionOLey",
        "funcion": "ejecutiva",
        "tipo": "entidadAdscritaAgencia",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Art. 225 num. 3; Ley Orgánica de Prevención de Lavado de Activos",
        "ambito_territorial": "nacional",
        "superior_id": "presidencia-republica",
        "relacion_superior": "adscripcion",
        "url_oficial": "https://www.uafe.gob.ec/",
    },
    {
        "id": "cosede",
        "nombre": "Corporación del Seguro de Depósitos, Fondo de Liquidez y Fondo de Seguros Privados",
        "sigla": "COSEDE",
        "art225": "num3_organismosEntidadesCreadosPorConstitucionOLey",
        "funcion": "ejecutiva",
        "tipo": "entidadAdscritaAgencia",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Art. 225 num. 3; COMF Art. 79",
        "ambito_territorial": "nacional",
        "superior_id": "ministerio-desarrollo-economico-productivo",
        "relacion_superior": "rectoriaSectorial",
        "url_oficial": "https://www.cosede.gob.ec/",
    },
    {
        "id": "snai",
        "nombre": "Servicio Nacional de Atención Integral a Personas Adultas Privadas de la Libertad y a Adolescentes Infractores",
        "sigla": "SNAI",
        "art225": "num3_organismosEntidadesCreadosPorConstitucionOLey",
        "funcion": "ejecutiva",
        "tipo": "entidadAdscritaAgencia",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 201-203, 225 num. 3",
        "ambito_territorial": "nacional",
        "superior_id": "ministerio-interior",
        "relacion_superior": "adscripcion",
        "url_oficial": "https://www.atencionintegral.gob.ec/",
    },
    {
        "id": "registro-oficial",
        "nombre": "Registro Oficial del Ecuador (Órgano del Gobierno del Ecuador, adscrito administrativa y presupuestariamente a la Corte Constitucional)",
        "sigla": "RO",
        "art225": "num3_organismosEntidadesCreadosPorConstitucionOLey",
        "funcion": "autonomoConstitucional",
        "tipo": "entidadAdscritaAgencia",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 137-138; LOGJCC Disposición Transitoria Décimo Segunda",
        "ambito_territorial": "nacional",
        "superior_id": "corte-constitucional",
        "relacion_superior": "adscripcion",
        "url_oficial": "https://www.registroficial.gob.ec/",
    },
    {
        "id": "consejo-comunicacion",
        "nombre": "Consejo de Desarrollo y Promoción de la Información y Comunicación",
        "sigla": "CCOM",
        "art225": "num3_organismosEntidadesCreadosPorConstitucionOLey",
        "funcion": "ejecutiva",
        "tipo": "entidadAdscritaAgencia",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Art. 225 num. 3; Ley Orgánica de Comunicación",
        "ambito_territorial": "nacional",
        "superior_id": "presidencia-republica",
        "relacion_superior": "adscripcion",
        "url_oficial": "https://www.consejodecomunicacion.gob.ec/",
    },
    # Fuerza Pública (Arts. 158-163 CRE)
    {
        "id": "fuerzas-armadas",
        "nombre": "Fuerzas Armadas del Ecuador",
        "sigla": "FFAA",
        "art225": "num1_organismosDependenciasFunciones",
        "funcion": "ejecutiva",
        "tipo": "fuerzaPublica",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 158-162",
        "ambito_territorial": "nacional",
        "superior_id": "ministerio-defensa-nacional",
        "relacion_superior": "dependenciaJerarquica",
        "url_oficial": "https://www.ccffaa.mil.ec/",
    },
    {
        "id": "policia-nacional",
        "nombre": "Policía Nacional del Ecuador",
        "sigla": "PN",
        "art225": "num1_organismosDependenciasFunciones",
        "funcion": "ejecutiva",
        "tipo": "fuerzaPublica",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 158, 163",
        "ambito_territorial": "nacional",
        "superior_id": "ministerio-interior",
        "relacion_superior": "dependenciaJerarquica",
        "url_oficial": "https://www.policia.gob.ec/",
    },
    # ------------------------------------------------------------------
    # 3. FUNCIÓN JUDICIAL Y JUSTICIA INDÍGENA (Arts. 167-203 CRE)
    # ------------------------------------------------------------------
    {
        "id": "corte-nacional-justicia",
        "nombre": "Corte Nacional de Justicia",
        "sigla": "CNJ",
        "art225": "num1_organismosDependenciasFunciones",
        "funcion": "judicialYJusticiaIndigena",
        "tipo": "corteTribunalJudicial",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 178 num. 1, 182-186",
        "ambito_territorial": "nacional",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": "https://www.cortenacional.gob.ec/",
    },
    {
        "id": "cortes-provinciales-justicia",
        "nombre": "Cortes Provinciales de Justicia",
        "sigla": "CPJ",
        "art225": "num1_organismosDependenciasFunciones",
        "funcion": "judicialYJusticiaIndigena",
        "tipo": "corteTribunalJudicial",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Art. 178 num. 2; COFJ Art. 206",
        "ambito_territorial": "provincial",
        "superior_id": "corte-nacional-justicia",
        "relacion_superior": "dependenciaJerarquica",
        "url_oficial": "https://www.funcionjudicial.gob.ec/",
    },
    {
        "id": "tribunales-juzgados",
        "nombre": "Tribunales y Juzgados de Primera Instancia y Juzgados de Paz",
        "sigla": "TJ-FJ",
        "art225": "num1_organismosDependenciasFunciones",
        "funcion": "judicialYJusticiaIndigena",
        "tipo": "corteTribunalJudicial",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 178 nums. 3-4, 189",
        "ambito_territorial": "cantonal",
        "superior_id": "cortes-provinciales-justicia",
        "relacion_superior": "dependenciaJerarquica",
        "url_oficial": "https://www.funcionjudicial.gob.ec/",
    },
    {
        "id": "consejo-judicatura",
        "nombre": "Consejo de la Judicatura",
        "sigla": "CJ",
        "art225": "num1_organismosDependenciasFunciones",
        "funcion": "judicialYJusticiaIndigena",
        "tipo": "consejoJudicatura",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 178, 179-181",
        "ambito_territorial": "nacional",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": "https://www.funcionjudicial.gob.ec/",
    },
    {
        "id": "fiscalia-general-estado",
        "nombre": "Fiscalía General del Estado",
        "sigla": "FGE",
        "art225": "num1_organismosDependenciasFunciones",
        "funcion": "judicialYJusticiaIndigena",
        "tipo": "organoAutonomoJudicial",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 178, 194-197",
        "ambito_territorial": "nacional",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": "https://www.fiscalia.gob.ec/",
    },
    {
        "id": "defensoria-publica",
        "nombre": "Defensoría Pública del Ecuador",
        "sigla": "DP",
        "art225": "num1_organismosDependenciasFunciones",
        "funcion": "judicialYJusticiaIndigena",
        "tipo": "organoAutonomoJudicial",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 178, 191-193",
        "ambito_territorial": "nacional",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": "https://www.defensoria.gob.ec/",
    },
    {
        "id": "organos-auxiliares-judiciales",
        "nombre": "Órganos Auxiliares de la Función Judicial (Servicio Notarial, Martilladores y Depositarios)",
        "sigla": "OAFJ",
        "art225": "num1_organismosDependenciasFunciones",
        "funcion": "judicialYJusticiaIndigena",
        "tipo": "organoAuxiliarJudicial",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 178, 199-200",
        "ambito_territorial": "nacional",
        "superior_id": "consejo-judicatura",
        "relacion_superior": "controlYSupervision",
        "url_oficial": "https://www.funcionjudicial.gob.ec/",
    },
    {
        "id": "justicia-indigena",
        "nombre": "Autoridades de las Comunidades, Pueblos y Nacionalidades Indígenas (Justicia Indígena)",
        "sigla": "JI",
        "art225": "num1_organismosDependenciasFunciones",
        "funcion": "judicialYJusticiaIndigena",
        "tipo": "justiciaIndigena",
        "nivel_competencia": "autonomiaConstitucional",
        "base_constitucional": "CRE Art. 171",
        "ambito_territorial": "territorial_indigena",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": None,
    },
    # ------------------------------------------------------------------
    # 4. FUNCIÓN DE TRANSPARENCIA Y CONTROL SOCIAL (Arts. 204-216 CRE)
    # ------------------------------------------------------------------
    {
        "id": "cpccs",
        "nombre": "Consejo de Participación Ciudadana y Control Social",
        "sigla": "CPCCS",
        "art225": "num1_organismosDependenciasFunciones",
        "funcion": "transparenciaYControlSocial",
        "tipo": "organoTransparenciaControl",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 204, 207-210",
        "ambito_territorial": "nacional",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": "https://www.cpccs.gob.ec/",
    },
    {
        "id": "cge",
        "nombre": "Contraloría General del Estado",
        "sigla": "CGE",
        "art225": "num1_organismosDependenciasFunciones",
        "funcion": "transparenciaYControlSocial",
        "tipo": "organoTransparenciaControl",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 204, 211-212",
        "ambito_territorial": "nacional",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": "https://www.contraloria.gob.ec/",
    },
    {
        "id": "defensoria-del-pueblo",
        "nombre": "Defensoría del Pueblo del Ecuador",
        "sigla": "DPE",
        "art225": "num1_organismosDependenciasFunciones",
        "funcion": "transparenciaYControlSocial",
        "tipo": "organoTransparenciaControl",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 204, 214-216",
        "ambito_territorial": "nacional",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": "https://www.dpe.gob.ec/",
    },
    # Superintendencias (Art. 213 CRE)
    {
        "id": "superintendencia-bancos",
        "nombre": "Superintendencia de Bancos",
        "sigla": "SB",
        "art225": "num1_organismosDependenciasFunciones",
        "funcion": "transparenciaYControlSocial",
        "tipo": "superintendencia",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 204, 213; COMF Art. 60",
        "ambito_territorial": "nacional",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": "https://www.superbancos.gob.ec/",
    },
    {
        "id": "superintendencia-companias-valores-seguros",
        "nombre": "Superintendencia de Compañías, Valores y Seguros",
        "sigla": "SCVS",
        "art225": "num1_organismosDependenciasFunciones",
        "funcion": "transparenciaYControlSocial",
        "tipo": "superintendencia",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 204, 213; Ley de Compañías; COMF",
        "ambito_territorial": "nacional",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": "https://www.supercias.gob.ec/",
    },
    {
        "id": "seps",
        "nombre": "Superintendencia de Economía Popular y Solidaria",
        "sigla": "SEPS",
        "art225": "num1_organismosDependenciasFunciones",
        "funcion": "transparenciaYControlSocial",
        "tipo": "superintendencia",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 204, 213; LOEPS Art. 146",
        "ambito_territorial": "nacional",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": "https://www.seps.gob.ec/",
    },
    {
        "id": "superintendencia-competencia-economica",
        "nombre": "Superintendencia de Competencia Económica",
        "sigla": "SCE",
        "art225": "num1_organismosDependenciasFunciones",
        "funcion": "transparenciaYControlSocial",
        "tipo": "superintendencia",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 204, 213; LORCPM",
        "ambito_territorial": "nacional",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": "https://www.sce.gob.ec/",
    },
    {
        "id": "sot",
        "nombre": "Superintendencia de Ordenamiento Territorial, Uso y Gestión del Suelo",
        "sigla": "SOT",
        "art225": "num1_organismosDependenciasFunciones",
        "funcion": "transparenciaYControlSocial",
        "tipo": "superintendencia",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 204, 213; LOOTUGS Art. 95",
        "ambito_territorial": "nacional",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": "https://www.sot.gob.ec/",
    },
    {
        "id": "spdp",
        "nombre": "Superintendencia de Protección de Datos Personales",
        "sigla": "SPDP",
        "art225": "num1_organismosDependenciasFunciones",
        "funcion": "transparenciaYControlSocial",
        "tipo": "superintendencia",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 66 num. 19, 204, 213; LOPDP Art. 75",
        "ambito_territorial": "nacional",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": "https://www.spdp.gob.ec/",
    },
    # ------------------------------------------------------------------
    # 5. FUNCIÓN ELECTORAL (Arts. 217-224 CRE)
    # ------------------------------------------------------------------
    {
        "id": "cne",
        "nombre": "Consejo Nacional Electoral",
        "sigla": "CNE",
        "art225": "num1_organismosDependenciasFunciones",
        "funcion": "electoral",
        "tipo": "organoElectoral",
        "nivel_competencia": "autonomiaConstitucional",
        "base_constitucional": "CRE Arts. 217-219",
        "ambito_territorial": "nacional",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": "https://www.cne.gob.ec/",
    },
    {
        "id": "tce",
        "nombre": "Tribunal Contencioso Electoral",
        "sigla": "TCE",
        "art225": "num1_organismosDependenciasFunciones",
        "funcion": "electoral",
        "tipo": "organoElectoral",
        "nivel_competencia": "autonomiaConstitucional",
        "base_constitucional": "CRE Arts. 217, 220-221",
        "ambito_territorial": "nacional",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": "https://www.tce.gob.ec/",
    },
    # ------------------------------------------------------------------
    # 6. ÓRGANOS CONSTITUCIONALES AUTÓNOMOS ESPECIALES
    # ------------------------------------------------------------------
    {
        "id": "corte-constitucional",
        "nombre": "Corte Constitucional del Ecuador",
        "sigla": "CCE",
        "art225": "num3_organismosEntidadesCreadosPorConstitucionOLey",
        "funcion": "autonomoConstitucional",
        "tipo": "corteConstitucional",
        "nivel_competencia": "autonomiaConstitucional",
        "base_constitucional": "CRE Arts. 429-440",
        "ambito_territorial": "nacional",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": "https://www.corteconstitucional.gob.ec/",
    },
    {
        "id": "procuraduria-general-estado",
        "nombre": "Procuraduría General del Estado",
        "sigla": "PGE",
        "art225": "num3_organismosEntidadesCreadosPorConstitucionOLey",
        "funcion": "autonomoConstitucional",
        "tipo": "procuraduriaGeneral",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 235-237",
        "ambito_territorial": "nacional",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": "https://www.pge.gob.ec/",
    },
    {
        "id": "jprm",
        "nombre": "Junta de Política y Regulación Monetaria (e integrada JPRFM)",
        "sigla": "JPRM",
        "art225": "num3_organismosEntidadesCreadosPorConstitucionOLey",
        "funcion": "autonomoConstitucional",
        "tipo": "autoridadMonetariaFinanciera",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 302-303; COMF",
        "ambito_territorial": "nacional",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": "https://www.bce.fin.ec/",
    },
    {
        "id": "jprf",
        "nombre": "Junta de Política y Regulación Financiera (y Monetaria)",
        "sigla": "JPRF",
        "art225": "num3_organismosEntidadesCreadosPorConstitucionOLey",
        "funcion": "autonomoConstitucional",
        "tipo": "autoridadMonetariaFinanciera",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 302-303; COMF",
        "ambito_territorial": "nacional",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": "https://www.bce.fin.ec/",
    },
    {
        "id": "banco-central-ecuador",
        "nombre": "Banco Central del Ecuador",
        "sigla": "BCE",
        "art225": "num3_organismosEntidadesCreadosPorConstitucionOLey",
        "funcion": "autonomoConstitucional",
        "tipo": "autoridadMonetariaFinanciera",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Art. 303; COMF Art. 26",
        "ambito_territorial": "nacional",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": "https://www.bce.fin.ec/",
    },
    # ------------------------------------------------------------------
    # 7. GADs Y REGÍMENES ESPECIALES (Art. 238 CRE + COOTAD)
    # ------------------------------------------------------------------
    {
        "id": "gad-regional-autonomo",
        "nombre": "Gobiernos Autónomos Descentralizados Regionales (Régimen General Art. 251 CRE)",
        "sigla": "GAD-REG",
        "art225": "num2_regimenAutonomoDescentralizado",
        "funcion": "gobiernoAutonomoDescentralizado",
        "tipo": "gadRegional",
        "nivel_competencia": "regionalExclusiva",
        "base_constitucional": "CRE Arts. 225 num. 2, 238, 251, 262; COOTAD Art. 30",
        "ambito_territorial": "regional",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": None,
    },
    {
        "id": "gad-provincial-regimen-general",
        "nombre": "24 Gobiernos Autónomos Descentralizados Provinciales (Régimen General Art. 252 CRE)",
        "sigla": "GAD-PROV-24",
        "art225": "num2_regimenAutonomoDescentralizado",
        "funcion": "gobiernoAutonomoDescentralizado",
        "tipo": "gadProvincial",
        "nivel_competencia": "provincialExclusiva",
        "base_constitucional": "CRE Arts. 225 num. 2, 238, 252, 263; COOTAD Art. 40",
        "ambito_territorial": "provincial",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": "https://www.congope.gob.ec/",
    },
    {
        "id": "gad-provincial-santo-domingo-tsachilas",
        "nombre": "Gobierno Autónomo Descentralizado Provincial de Santo Domingo de los Tsáchilas",
        "sigla": "GAD-PST",
        "art225": "num2_regimenAutonomoDescentralizado",
        "funcion": "gobiernoAutonomoDescentralizado",
        "tipo": "gadProvincial",
        "nivel_competencia": "provincialExclusiva",
        "base_constitucional": "CRE Arts. 225 num. 2, 238, 252, 263; COOTAD Art. 40",
        "ambito_territorial": "provincial_santo_domingo",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": "https://www.gptsachila.gob.ec/",
    },
    {
        "id": "gad-dmq-quito",
        "nombre": "Gobierno Autónomo Descentralizado del Distrito Metropolitano de Quito",
        "sigla": "GAD-DMQ",
        "art225": "num2_regimenAutonomoDescentralizado",
        "funcion": "gobiernoAutonomoDescentralizado",
        "tipo": "gadDistritoMetropolitano",
        "nivel_competencia": "cantonalExclusiva",
        "base_constitucional": "CRE Arts. 225 num. 2, 238, 254, 266; COOTAD Art. 84",
        "ambito_territorial": "distrital_quito",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": "https://www.quito.gob.ec/",
    },
    {
        "id": "gad-municipal-regimen-general",
        "nombre": "221 Gobiernos Autónomos Descentralizados Municipales / Cantonales (Régimen General Art. 253 CRE)",
        "sigla": "GAD-MUN-221",
        "art225": "num2_regimenAutonomoDescentralizado",
        "funcion": "gobiernoAutonomoDescentralizado",
        "tipo": "gadMunicipalCantonal",
        "nivel_competencia": "cantonalExclusiva",
        "base_constitucional": "CRE Arts. 225 num. 2, 238, 253, 264; COOTAD Art. 53",
        "ambito_territorial": "cantonal",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": "https://www.ame.gob.ec/",
    },
    {
        "id": "gad-municipal-santo-domingo",
        "nombre": "Gobierno Autónomo Descentralizado Municipal de Santo Domingo",
        "sigla": "GAD-MSD",
        "art225": "num2_regimenAutonomoDescentralizado",
        "funcion": "gobiernoAutonomoDescentralizado",
        "tipo": "gadMunicipalCantonal",
        "nivel_competencia": "cantonalExclusiva",
        "base_constitucional": "CRE Arts. 225 num. 2, 238, 253, 264; COOTAD Art. 53",
        "ambito_territorial": "cantonal_santo_domingo",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": "https://www.santodomingo.gob.ec/",
    },
    {
        "id": "gad-municipal-guayaquil",
        "nombre": "Gobierno Autónomo Descentralizado Municipal de Guayaquil",
        "sigla": "GAD-MGYE",
        "art225": "num2_regimenAutonomoDescentralizado",
        "funcion": "gobiernoAutonomoDescentralizado",
        "tipo": "gadMunicipalCantonal",
        "nivel_competencia": "cantonalExclusiva",
        "base_constitucional": "CRE Arts. 225 num. 2, 238, 253, 264; COOTAD Art. 53",
        "ambito_territorial": "cantonal_guayaquil",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": "https://www.guayaquil.gob.ec/",
    },
    {
        "id": "gad-municipal-cuenca",
        "nombre": "Gobierno Autónomo Descentralizado Municipal del Cantón Cuenca",
        "sigla": "GAD-MCUE",
        "art225": "num2_regimenAutonomoDescentralizado",
        "funcion": "gobiernoAutonomoDescentralizado",
        "tipo": "gadMunicipalCantonal",
        "nivel_competencia": "cantonalExclusiva",
        "base_constitucional": "CRE Arts. 225 num. 2, 238, 253, 264; COOTAD Art. 53",
        "ambito_territorial": "cantonal_cuenca",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": "https://www.cuenca.gob.ec/",
    },
    {
        "id": "gad-parroquial-rural",
        "nombre": "Juntas Parroquiales Rurales del Ecuador (GADs Parroquiales Rurales)",
        "sigla": "GAD-PAR",
        "art225": "num2_regimenAutonomoDescentralizado",
        "funcion": "gobiernoAutonomoDescentralizado",
        "tipo": "gadParroquialRural",
        "nivel_competencia": "parroquialExclusiva",
        "base_constitucional": "CRE Arts. 225 num. 2, 238, 255, 267; COOTAD Art. 63",
        "ambito_territorial": "parroquial",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": "https://www.conagopare.gob.ec/",
    },
    {
        "id": "cgreg-galapagos",
        "nombre": "Consejo de Gobierno del Régimen Especial de la Provincia de Galápagos",
        "sigla": "CGREG",
        "art225": "num2_regimenAutonomoDescentralizado",
        "funcion": "regimenEspecialTerritorial",
        "tipo": "regimenEspecial",
        "nivel_competencia": "provincialExclusiva",
        "base_constitucional": "CRE Arts. 225 num. 2, 242, 258; LOREG",
        "ambito_territorial": "galapagos",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": "https://www.gobiernogalapagos.gob.ec/",
    },
    {
        "id": "regimen-especial-cti",
        "nombre": "Circunscripciones Territoriales Indígenas, Afroecuatorianas y Montubias",
        "sigla": "CTI",
        "art225": "num2_regimenAutonomoDescentralizado",
        "funcion": "regimenEspecialTerritorial",
        "tipo": "regimenEspecial",
        "nivel_competencia": "concurrente",
        "base_constitucional": "CRE Arts. 242, 257; COOTAD Art. 93",
        "ambito_territorial": "circunscripcion_especial",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": None,
    },
    # ------------------------------------------------------------------
    # 8. EMPRESAS PÚBLICAS (Art. 315 CRE + LOEP)
    # ------------------------------------------------------------------
    # 8.1 Función Ejecutiva (LOEP Art. 5 num. 1)
    {
        "id": "ep-petroecuador",
        "nombre": "Empresa Pública de Hidrocarburos del Ecuador EP Petroecuador",
        "sigla": "EP-PETROECUADOR",
        "art225": "num3_organismosEntidadesCreadosPorConstitucionOLey",
        "funcion": "empresaPublica",
        "tipo": "empresaPublicaEjecutiva",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Art. 315; LOEP Art. 5 num. 1",
        "ambito_territorial": "nacional",
        "superior_id": "presidencia-republica",
        "relacion_superior": "creacionEmpresaPublica",
        "url_oficial": "https://www.eppetroecuador.ec/",
    },
    {
        "id": "ep-celec",
        "nombre": "Corporación Eléctrica del Ecuador CELEC EP",
        "sigla": "CELEC-EP",
        "art225": "num3_organismosEntidadesCreadosPorConstitucionOLey",
        "funcion": "empresaPublica",
        "tipo": "empresaPublicaEjecutiva",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Art. 315; LOEP Art. 5 num. 1",
        "ambito_territorial": "nacional",
        "superior_id": "presidencia-republica",
        "relacion_superior": "creacionEmpresaPublica",
        "url_oficial": "https://www.celec.gob.ec/",
    },
    {
        "id": "ep-cnel",
        "nombre": "Corporación Nacional de Electricidad CNEL EP",
        "sigla": "CNEL-EP",
        "art225": "num3_organismosEntidadesCreadosPorConstitucionOLey",
        "funcion": "empresaPublica",
        "tipo": "empresaPublicaEjecutiva",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Art. 315; LOEP Art. 5 num. 1",
        "ambito_territorial": "nacional",
        "superior_id": "presidencia-republica",
        "relacion_superior": "creacionEmpresaPublica",
        "url_oficial": "https://www.cnelep.gob.ec/",
    },
    {
        "id": "ep-cnt",
        "nombre": "Corporación Nacional de Telecomunicaciones CNT EP",
        "sigla": "CNT-EP",
        "art225": "num3_organismosEntidadesCreadosPorConstitucionOLey",
        "funcion": "empresaPublica",
        "tipo": "empresaPublicaEjecutiva",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Art. 315; LOEP Art. 5 num. 1",
        "ambito_territorial": "nacional",
        "superior_id": "presidencia-republica",
        "relacion_superior": "creacionEmpresaPublica",
        "url_oficial": "https://www.cnt.gob.ec/",
    },
    {
        "id": "ep-flopec",
        "nombre": "Empresa Pública Flota Petrolera Ecuatoriana FLOPEC EP",
        "sigla": "FLOPEC-EP",
        "art225": "num3_organismosEntidadesCreadosPorConstitucionOLey",
        "funcion": "empresaPublica",
        "tipo": "empresaPublicaEjecutiva",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Art. 315; LOEP Art. 5 num. 1",
        "ambito_territorial": "nacional",
        "superior_id": "presidencia-republica",
        "relacion_superior": "creacionEmpresaPublica",
        "url_oficial": "https://www.flopec.com.ec/",
    },
    {
        "id": "ep-enami",
        "nombre": "Empresa Nacional Minera ENAMI EP",
        "sigla": "ENAMI-EP",
        "art225": "num3_organismosEntidadesCreadosPorConstitucionOLey",
        "funcion": "empresaPublica",
        "tipo": "empresaPublicaEjecutiva",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Art. 315; LOEP Art. 5 num. 1",
        "ambito_territorial": "nacional",
        "superior_id": "presidencia-republica",
        "relacion_superior": "creacionEmpresaPublica",
        "url_oficial": "https://www.enamiep.gob.ec/",
    },
    # 8.2 Empresas Públicas de GADs (Art. 225 num. 4 CRE + LOEP Art. 5 num. 2)
    {
        "id": "ep-epmaps",
        "nombre": "Empresa Pública Metropolitana de Agua Potable y Saneamiento (Quito)",
        "sigla": "EPMAPS",
        "art225": "num4_personasJuridicasCreadasPorActoNormativoGAD",
        "funcion": "empresaPublica",
        "tipo": "empresaPublicaGAD",
        "nivel_competencia": "cantonalExclusiva",
        "base_constitucional": "CRE Arts. 225 num. 4, 315; LOEP Art. 5 num. 2",
        "ambito_territorial": "distrital_quito",
        "superior_id": "gad-dmq-quito",
        "relacion_superior": "creacionEmpresaPublica",
        "url_oficial": "https://www.aguaquito.gob.ec/",
    },
    {
        "id": "ep-epmmop",
        "nombre": "Empresa Pública Metropolitana de Movilidad y Obras Públicas (Quito)",
        "sigla": "EPMMOP",
        "art225": "num4_personasJuridicasCreadasPorActoNormativoGAD",
        "funcion": "empresaPublica",
        "tipo": "empresaPublicaGAD",
        "nivel_competencia": "cantonalExclusiva",
        "base_constitucional": "CRE Arts. 225 num. 4, 315; LOEP Art. 5 num. 2",
        "ambito_territorial": "distrital_quito",
        "superior_id": "gad-dmq-quito",
        "relacion_superior": "creacionEmpresaPublica",
        "url_oficial": "https://www.epmmop.gob.ec/",
    },
    {
        "id": "ep-emapa-sd",
        "nombre": "Empresa Pública Municipal de Agua Potable y Alcantarillado de Santo Domingo",
        "sigla": "EMAPA-SD",
        "art225": "num4_personasJuridicasCreadasPorActoNormativoGAD",
        "funcion": "empresaPublica",
        "tipo": "empresaPublicaGAD",
        "nivel_competencia": "cantonalExclusiva",
        "base_constitucional": "CRE Arts. 225 num. 4, 315; LOEP Art. 5 num. 2",
        "ambito_territorial": "cantonal_santo_domingo",
        "superior_id": "gad-municipal-santo-domingo",
        "relacion_superior": "creacionEmpresaPublica",
        "url_oficial": "https://www.epmapasd.gob.ec/",
    },
    {
        "id": "ep-epmt-sd",
        "nombre": "Empresa Pública Municipal de Transporte Terrestre, Tránsito, Seguridad Vial y Terminales Terrestres de Santo Domingo",
        "sigla": "EPMT-SD",
        "art225": "num4_personasJuridicasCreadasPorActoNormativoGAD",
        "funcion": "empresaPublica",
        "tipo": "empresaPublicaGAD",
        "nivel_competencia": "cantonalExclusiva",
        "base_constitucional": "CRE Arts. 225 num. 4, 315; LOEP Art. 5 num. 2",
        "ambito_territorial": "cantonal_santo_domingo",
        "superior_id": "gad-municipal-santo-domingo",
        "relacion_superior": "creacionEmpresaPublica",
        "url_oficial": "https://www.epmtsd.gob.ec/",
    },
    {
        "id": "ep-etapa-cuenca",
        "nombre": "Empresa Pública Municipal de Telecomunicaciones, Agua Potable, Alcantarillado y Saneamiento de Cuenca",
        "sigla": "ETAPA-EP",
        "art225": "num4_personasJuridicasCreadasPorActoNormativoGAD",
        "funcion": "empresaPublica",
        "tipo": "empresaPublicaGAD",
        "nivel_competencia": "cantonalExclusiva",
        "base_constitucional": "CRE Arts. 225 num. 4, 315; LOEP Art. 5 num. 2",
        "ambito_territorial": "cantonal_cuenca",
        "superior_id": "gad-municipal-cuenca",
        "relacion_superior": "creacionEmpresaPublica",
        "url_oficial": "https://www.etapa.net.ec/",
    },
    {
        "id": "ep-segura-gye",
        "nombre": "Empresa Pública Municipal para la Gestión de Riesgos y Control de Seguridad de Guayaquil",
        "sigla": "SEGURA-EP",
        "art225": "num4_personasJuridicasCreadasPorActoNormativoGAD",
        "funcion": "empresaPublica",
        "tipo": "empresaPublicaGAD",
        "nivel_competencia": "cantonalExclusiva",
        "base_constitucional": "CRE Arts. 225 num. 4, 315; LOEP Art. 5 num. 2",
        "ambito_territorial": "cantonal_guayaquil",
        "superior_id": "gad-municipal-guayaquil",
        "relacion_superior": "creacionEmpresaPublica",
        "url_oficial": "https://www.guayaquil.gob.ec/",
    },
    # 8.3 Empresas Públicas Universitarias (LOEP Art. 5 num. 3)
    {
        "id": "ep-universitarias",
        "nombre": "Empresas Públicas creadas por Universidades y Escuelas Politécnicas Públicas",
        "sigla": "EP-UNIV",
        "art225": "num3_organismosEntidadesCreadosPorConstitucionOLey",
        "funcion": "empresaPublica",
        "tipo": "empresaPublicaUniversitaria",
        "nivel_competencia": "concurrente",
        "base_constitucional": "CRE Arts. 315, 355; LOEP Art. 5 num. 3",
        "ambito_territorial": "nacional",
        "superior_id": "universidades-publicas",
        "relacion_superior": "creacionEmpresaPublica",
        "url_oficial": None,
    },
    # ------------------------------------------------------------------
    # 9. OTROS ENTES PÚBLICOS ESPECIALIZADOS (Art. 225 nums. 3 y 4)
    # ------------------------------------------------------------------
    # 9.1 Seguridad Social (Arts. 367-374 CRE)
    {
        "id": "iess",
        "nombre": "Instituto Ecuatoriano de Seguridad Social",
        "sigla": "IESS",
        "art225": "num3_organismosEntidadesCreadosPorConstitucionOLey",
        "funcion": "sistemaSeguridadSocial",
        "tipo": "institucionSeguridadSocial",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 225 num. 3, 367-371; Ley de Seguridad Social",
        "ambito_territorial": "nacional",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": "https://www.iess.gob.ec/",
    },
    {
        "id": "biess",
        "nombre": "Banco del Instituto Ecuatoriano de Seguridad Social",
        "sigla": "BIESS",
        "art225": "num3_organismosEntidadesCreadosPorConstitucionOLey",
        "funcion": "sistemaSeguridadSocial",
        "tipo": "institucionSeguridadSocial",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 225 num. 3, 372; Ley del BIESS",
        "ambito_territorial": "nacional",
        "superior_id": "iess",
        "relacion_superior": "adscripcion",
        "url_oficial": "https://www.biess.fin.ec/",
    },
    {
        "id": "issfa",
        "nombre": "Instituto de Seguridad Social de las Fuerzas Armadas",
        "sigla": "ISSFA",
        "art225": "num3_organismosEntidadesCreadosPorConstitucionOLey",
        "funcion": "sistemaSeguridadSocial",
        "tipo": "institucionSeguridadSocial",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 225 num. 3, 370; Ley de Seguridad Social de las FFAA",
        "ambito_territorial": "nacional",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": "https://www.issfa.mil.ec/",
    },
    {
        "id": "isspol",
        "nombre": "Instituto de Seguridad Social de la Policía Nacional",
        "sigla": "ISSPOL",
        "art225": "num3_organismosEntidadesCreadosPorConstitucionOLey",
        "funcion": "sistemaSeguridadSocial",
        "tipo": "institucionSeguridadSocial",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 225 num. 3, 370; Ley de Seguridad Social de la PN",
        "ambito_territorial": "nacional",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": "https://www.isspol.org.ec/",
    },
    # 9.2 Banca Pública / Entidades Financieras Públicas (Arts. 309-310 CRE)
    {
        "id": "cfn",
        "nombre": "Corporación Financiera Nacional B.P.",
        "sigla": "CFN",
        "art225": "num3_organismosEntidadesCreadosPorConstitucionOLey",
        "funcion": "bancaPublica",
        "tipo": "bancaPublica",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 225 num. 3, 309-310; COMF",
        "ambito_territorial": "nacional",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": "https://www.cfn.fin.ec/",
    },
    {
        "id": "banecuador",
        "nombre": "BanEcuador B.P.",
        "sigla": "BANECUADOR",
        "art225": "num3_organismosEntidadesCreadosPorConstitucionOLey",
        "funcion": "bancaPublica",
        "tipo": "bancaPublica",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 225 num. 3, 309-310; D.E. 677",
        "ambito_territorial": "nacional",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": "https://www.banecuador.fin.ec/",
    },
    {
        "id": "bde",
        "nombre": "Banco de Desarrollo del Ecuador B.P.",
        "sigla": "BDE",
        "art225": "num3_organismosEntidadesCreadosPorConstitucionOLey",
        "funcion": "bancaPublica",
        "tipo": "bancaPublica",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 225 num. 3, 309-310; COMF",
        "ambito_territorial": "nacional",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": "https://www.bde.fin.ec/",
    },
    {
        "id": "conafips",
        "nombre": "Corporación Nacional de Finanzas Populares y Solidarias",
        "sigla": "CONAFIPS",
        "art225": "num3_organismosEntidadesCreadosPorConstitucionOLey",
        "funcion": "bancaPublica",
        "tipo": "bancaPublica",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 225 num. 3, 311; LOEPS Art. 158",
        "ambito_territorial": "nacional",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": "https://www.finanzaspopulares.gob.ec/",
    },
    # 9.3 Educación Superior Pública y Consejos de Igualdad
    {
        "id": "universidades-publicas",
        "nombre": "Universidades y Escuelas Politécnicas Públicas del Ecuador",
        "sigla": "UEPP",
        "art225": "num3_organismosEntidadesCreadosPorConstitucionOLey",
        "funcion": "educacionSuperiorPublica",
        "tipo": "universidadPublica",
        "nivel_competencia": "autonomiaConstitucional",
        "base_constitucional": "CRE Arts. 225 num. 3, 355; LOES",
        "ambito_territorial": "nacional",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": "https://www.ces.gob.ec/",
    },
    {
        "id": "ces",
        "nombre": "Consejo de Educación Superior",
        "sigla": "CES",
        "art225": "num3_organismosEntidadesCreadosPorConstitucionOLey",
        "funcion": "educacionSuperiorPublica",
        "tipo": "organismoEducacionSuperior",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Art. 353 num. 1; LOES Art. 166",
        "ambito_territorial": "nacional",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": "https://www.ces.gob.ec/",
    },
    {
        "id": "caces",
        "nombre": "Consejo de Aseguramiento de la Calidad de la Educación Superior",
        "sigla": "CACES",
        "art225": "num3_organismosEntidadesCreadosPorConstitucionOLey",
        "funcion": "educacionSuperiorPublica",
        "tipo": "organismoEducacionSuperior",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Art. 353 num. 2; LOES Art. 171",
        "ambito_territorial": "nacional",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": "https://www.caces.gob.ec/",
    },
    {
        "id": "consejos-nacionales-igualdad",
        "nombre": "Consejos Nacionales para la Igualdad (Género, Intergeneracional, Pueblos y Nacionalidades, Discapacidades, Movilidad Humana)",
        "sigla": "CNI",
        "art225": "num3_organismosEntidadesCreadosPorConstitucionOLey",
        "funcion": "autonomoConstitucional",
        "tipo": "consejoIgualdad",
        "nivel_competencia": "centralExclusiva",
        "base_constitucional": "CRE Arts. 156-157; LOCNI",
        "ambito_territorial": "nacional",
        "superior_id": None,
        "relacion_superior": None,
        "url_oficial": "https://www.igualdadgenero.gob.ec/",
    },
]


# Mapeo determinista de subrogación para las 99 entidades extintas/fusionadas de
# `lean/datos/instituciones_suprimidas.json` hacia las instituciones activas del catálogo.
def clasificar_subrogacion(ent: dict) -> tuple[str, str | None]:
    """Devuelve `(estado_subrogacion, sucesora_id)` para una entidad de `instituciones_suprimidas.json`.
    `estado_subrogacion` ∈ {'subrogacionExpresa', 'subrogacionParcial', 'vacioSubrogacion'}.
    """
    eid = ent["id"]
    suc = ent["sucesora"].lower()

    # Vacío de subrogación / liquidación sin sucesor orgánico único
    if eid in ("fondo-de-solidaridad", "inecel", "consep", "secretaria-tecnica-de-drogas", "supercom"):
        if eid in ("fondo-de-solidaridad", "inecel"):
            return ("vacioSubrogacion", None)
        if eid == "supercom":
            return ("subrogacionParcial", "consejo-comunicacion")
        return ("subrogacionParcial", "ministerio-salud-publica")

    if eid == "banco-ecuatoriano-de-la-vivienda":
        return ("subrogacionParcial", "bde")
    if eid == "ministerios-coordinadores":
        return ("subrogacionParcial", "ministerio-desarrollo-economico-productivo")
    if eid == "consejo-de-seguridad-nacional":
        return ("subrogacionParcial", "ministerio-defensa-nacional")
    if eid == "agencia-de-garantia-de-depositos":
        return ("subrogacionParcial", "cosede")
    if eid == "superintendencia-de-bancos-y-seguros":
        return ("subrogacionParcial", "superintendencia-bancos")
    if eid == "ministerio-de-justicia":
        return ("subrogacionParcial", "ministerio-gobierno")
    if eid == "tribunal-supremo-electoral":
        return ("subrogacionParcial", "cne")
    if eid == "junta-monetaria":
        return ("subrogacionExpresa", "jprm")

    # Reglas deterministas por sucesor principal verificable en el catálogo activo
    if "asamblea nacional" in suc or "asambleístas" in suc or "asambleistas" in suc:
        return ("subrogacionExpresa", "asamblea-nacional")
    if "corte constitucional" in suc:
        return ("subrogacionExpresa", "corte-constitucional")
    if "corte nacional de justicia" in suc:
        return ("subrogacionExpresa", "corte-nacional-justicia")
    if "cortes provinciales" in suc:
        return ("subrogacionExpresa", "cortes-provinciales-justicia")
    if "tribunales distritales" in suc:
        return ("subrogacionExpresa", "tribunales-juzgados")
    if "consejo de la judicatura" in suc:
        return ("subrogacionExpresa", "consejo-judicatura")
    if "fiscalía general" in suc or "fiscalia general" in suc:
        return ("subrogacionExpresa", "fiscalia-general-estado")
    if "consejo nacional electoral" in suc:
        return ("subrogacionExpresa", "cne")
    if "consejo de participación ciudadana" in suc or "consejo de participacion ciudadana" in suc:
        return ("subrogacionExpresa", "cpccs")
    if "arcotel" in suc:
        return ("subrogacionExpresa", "arcotel")
    if "arcernnr" in suc or "energía y recursos naturales no renovables" in suc:
        return ("subrogacionExpresa", "arcernnr")
    if "senadi" in suc or "derechos intelectuales" in suc:
        return ("subrogacionExpresa", "senadi")
    if "sercop" in suc or "contratación pública" in suc:
        return ("subrogacionExpresa", "sercop")
    if "senae" in suc or "aduana del ecuador" in suc or "vigilancia aduanera" in suc:
        return ("subrogacionExpresa", "senae")
    if "servicio de rentas internas" in suc or "(sri)" in suc:
        return ("subrogacionExpresa", "sri")
    if "banecuador" in suc:
        return ("subrogacionExpresa", "banecuador")
    if "caces" in suc:
        return ("subrogacionExpresa", "caces")
    if "consejo de educación superior" in suc or "(ces)" in suc:
        return ("subrogacionExpresa", "ces")
    if "consejo nacional para la igualdad" in suc:
        return ("subrogacionExpresa", "consejos-nacionales-igualdad")
    if "galápagos" in suc or "galapagos" in suc:
        return ("subrogacionExpresa", "cgreg-galapagos")
    if "comisión de tránsito del ecuador" in suc or "(cte)" in suc:
        return ("subrogacionExpresa", "cte")
    if "agencia nacional de regulación y control del transporte" in suc or "(ant)" in suc:
        return ("subrogacionExpresa", "ant")
    if "agrocalidad" in suc:
        return ("subrogacionExpresa", "agrocalidad")
    if "snai" in suc or "atención integral a personas adultas privadas" in suc:
        return ("subrogacionExpresa", "snai")
    if "consejo de desarrollo y promoción de la información" in suc:
        return ("subrogacionExpresa", "consejo-comunicacion")
    if "superintendencia de competencia económica" in suc or "(sce)" in suc:
        return ("subrogacionExpresa", "superintendencia-competencia-economica")
    if "superintendencia de compañías" in suc or "superintendencia de companias" in suc:
        return ("subrogacionExpresa", "superintendencia-companias-valores-seguros")
    if "superintendencia de bancos" in suc:
        return ("subrogacionParcial", "superintendencia-bancos")
    if "junta de política y regulación" in suc or "junta de politica y regulacion" in suc:
        return ("subrogacionExpresa", "jprf")
    if "ministerio de ambiente y energía" in suc or "ministerio de ambiente y energia" in suc:
        return ("subrogacionExpresa", "ministerio-ambiente-energia")
    if "ministerio de educación, deporte y cultura" in suc or "ministerio de educacion, deporte y cultura" in suc:
        return ("subrogacionExpresa", "ministerio-educacion-deporte-cultura")
    if "ministerio de desarrollo económico y productivo" in suc or "ministerio de desarrollo economico y productivo" in suc:
        return ("subrogacionExpresa", "ministerio-desarrollo-economico-productivo")
    if "ministerio de trabajo y desarrollo humano" in suc:
        return ("subrogacionExpresa", "ministerio-trabajo-desarrollo-humano")
    if "ministerio de infraestructura y tecnología" in suc or "ministerio de infraestructura y tecnologia" in suc:
        return ("subrogacionExpresa", "ministerio-infraestructura-tecnologia")
    if "secretaría general de la administración pública" in suc or "secretaria general de la administracion publica" in suc:
        return ("subrogacionExpresa", "secretaria-general-administracion-publica")
    if "ministerio de defensa" in suc:
        return ("subrogacionExpresa", "ministerio-defensa-nacional")
    if "ministerio de gobierno" in suc:
        return ("subrogacionParcial", "ministerio-gobierno")
    if "autoridad agraria" in suc or "agricultura" in suc:
        return ("subrogacionExpresa", "ministerio-desarrollo-economico-productivo")
    if "salud" in suc:
        return ("subrogacionExpresa", "ministerio-salud-publica")
    if "comercio exterior" in suc or "zonas especiales" in suc or "inversiones" in suc:
        return ("subrogacionExpresa", "ministerio-desarrollo-economico-productivo")
    if "procuraduría" in suc or "procuraduria" in suc:
        return ("subrogacionExpresa", "procuraduria-general-estado")
    if "banco de desarrollo" in suc:
        return ("subrogacionExpresa", "bde")
    if "riesgos" in suc:
        return ("subrogacionExpresa", "secretaria-gestion-riesgos")
    if "planificación" in suc or "planificacion" in suc:
        return ("subrogacionExpresa", "secretaria-general-administracion-publica")
    if "turismo" in suc:
        return ("subrogacionExpresa", "ministerio-desarrollo-economico-productivo")
    if "telecomunicaciones" in suc or "vivienda" in suc or "transporte" in suc or "obras públicas" in suc:
        return ("subrogacionExpresa", "ministerio-infraestructura-tecnologia")
    if "trabajo" in suc or "bienestar" in suc or "inclusión" in suc:
        return ("subrogacionExpresa", "ministerio-trabajo-desarrollo-humano")
    if "educación" in suc or "educacion" in suc or "cultura" in suc or "deporte" in suc:
        return ("subrogacionExpresa", "ministerio-educacion-deporte-cultura")
    if "ambiente" in suc or "energía" in suc or "energia" in suc or "agua" in suc or "hidrocarburos" in suc or "minería" in suc:
        return ("subrogacionExpresa", "ministerio-ambiente-energia")
    if "finanzas" in suc or "economía" in suc or "economia" in suc:
        return ("subrogacionExpresa", "ministerio-desarrollo-economico-productivo")

    # Fallback conservador: si no hay mapeo unívoco, declarar vacío/parcial explícito
    return ("vacioSubrogacion", None)


def construir_registro_instituciones(root: pathlib.Path) -> dict:
    sup_path = root / "lean" / "datos" / "instituciones_suprimidas.json"
    sup_raw = json.loads(sup_path.read_text(encoding="utf-8"))

    activas_ids = {x["id"] for x in INSTITUCIONES_ACTIVAS}
    check_req(len(activas_ids) == len(INSTITUCIONES_ACTIVAS), "IDs duplicados en INSTITUCIONES_ACTIVAS")

    instituciones: list[dict] = []
    relaciones: list[dict] = []

    for x in sorted(INSTITUCIONES_ACTIVAS, key=lambda r: r["id"]):
        rec = {
            "id": x["id"],
            "nombre": x["nombre"],
            "sigla": x["sigla"],
            "art225": x["art225"],
            "funcion": x["funcion"],
            "tipo": x["tipo"],
            "nivel_competencia": x["nivel_competencia"],
            "estado_subrogacion": "vigenteActiva",
            "sucesora_id": None,
            "base_constitucional": x["base_constitucional"],
            "ambito_territorial": x["ambito_territorial"],
            "url_oficial": x["url_oficial"],
        }
        instituciones.append(rec)
        if x["superior_id"] is not None:
            check_req(x["superior_id"] in activas_ids, f"superior_id inexistente: {x['superior_id']}")
            relaciones.append({
                "origen": x["id"],
                "destino": x["superior_id"],
                "relacion": x["relacion_superior"],
                "fundamento": x["base_constitucional"],
            })

    # Relaciones constitucionales de autonomía, rectoría y control transversal
    relaciones_adicionales = [
        # Control externo transversal de Contraloría (Art. 211 CRE) sobre las 5 Funciones, GADs y Empresas Públicas
        ("cge", "presidencia-republica", "controlYSupervision", "CRE Art. 211"),
        ("cge", "asamblea-nacional", "controlYSupervision", "CRE Art. 211"),
        ("cge", "consejo-judicatura", "controlYSupervision", "CRE Art. 211"),
        ("cge", "cne", "controlYSupervision", "CRE Art. 211"),
        ("cge", "gad-dmq-quito", "controlYSupervision", "CRE Art. 211"),
        ("cge", "gad-municipal-santo-domingo", "controlYSupervision", "CRE Art. 211"),
        ("cge", "gad-provincial-santo-domingo-tsachilas", "controlYSupervision", "CRE Art. 211"),
        ("cge", "ep-petroecuador", "controlYSupervision", "CRE Art. 211; LOEP Art. 47"),
        ("cge", "ep-emapa-sd", "controlYSupervision", "CRE Art. 211; LOEP Art. 47"),
        ("cge", "ep-epmt-sd", "controlYSupervision", "CRE Art. 211; LOEP Art. 47"),
        ("cge", "iess", "controlYSupervision", "CRE Art. 211"),
        # Supervisión técnica sectorial de Superintendencias (Art. 213 CRE)
        ("superintendencia-bancos", "cfn", "controlYSupervision", "CRE Art. 213; COMF Art. 60"),
        ("superintendencia-bancos", "banecuador", "controlYSupervision", "CRE Art. 213; COMF Art. 60"),
        ("superintendencia-bancos", "bde", "controlYSupervision", "CRE Art. 213; COMF Art. 60"),
        ("superintendencia-bancos", "biess", "controlYSupervision", "CRE Art. 213; COMF Art. 60"),
        ("superintendencia-bancos", "iess", "controlYSupervision", "CRE Art. 213; LSS Art. 304"),
        ("seps", "conafips", "controlYSupervision", "CRE Art. 213; LOEPS"),
        ("sot", "gad-dmq-quito", "controlYSupervision", "CRE Art. 213; LOOTUGS Art. 96"),
        ("sot", "gad-municipal-santo-domingo", "controlYSupervision", "CRE Art. 213; LOOTUGS Art. 96"),
        ("sot", "gad-municipal-guayaquil", "controlYSupervision", "CRE Art. 213; LOOTUGS Art. 96"),
        ("sot", "gad-municipal-cuenca", "controlYSupervision", "CRE Art. 213; LOOTUGS Art. 96"),
        # Rectoría política y financiera
        ("jprm", "banco-central-ecuador", "rectoriaSectorial", "CRE Art. 303; COMF"),
        ("jprf", "superintendencia-bancos", "rectoriaSectorial", "CRE Art. 303; COMF"),
        ("ministerio-ambiente-energia", "ep-petroecuador", "rectoriaSectorial", "CRE Art. 313; LOEP"),
        ("ministerio-ambiente-energia", "ep-celec", "rectoriaSectorial", "CRE Art. 313; LOEP"),
        ("ministerio-ambiente-energia", "ep-cnel", "rectoriaSectorial", "CRE Art. 313; LOEP"),
        ("ministerio-ambiente-energia", "ep-enami", "rectoriaSectorial", "CRE Art. 313; LOEP"),
        ("ministerio-infraestructura-tecnologia", "ep-cnt", "rectoriaSectorial", "CRE Art. 313; LOEP"),
        ("ces", "universidades-publicas", "rectoriaSectorial", "CRE Art. 353 num. 1; LOES"),
        ("caces", "universidades-publicas", "controlYSupervision", "CRE Art. 353 num. 2; LOES"),
        # Autonomías constitucionales y territoriales (Arts. 238, 355, 429)
        ("corte-constitucional", "asamblea-nacional", "autonomiaConstitucional", "CRE Arts. 429, 436"),
        ("corte-constitucional", "presidencia-republica", "autonomiaConstitucional", "CRE Arts. 429, 436"),
        ("gad-provincial-santo-domingo-tsachilas", "presidencia-republica", "autonomiaGAD", "CRE Art. 238"),
        ("gad-municipal-santo-domingo", "presidencia-republica", "autonomiaGAD", "CRE Art. 238"),
        ("gad-dmq-quito", "presidencia-republica", "autonomiaGAD", "CRE Art. 238"),
        ("gad-municipal-guayaquil", "presidencia-republica", "autonomiaGAD", "CRE Art. 238"),
        ("gad-municipal-cuenca", "presidencia-republica", "autonomiaGAD", "CRE Art. 238"),
        ("universidades-publicas", "ministerio-educacion-deporte-cultura", "autonomiaConstitucional", "CRE Art. 355"),
    ]
    for o, d, r, f in relaciones_adicionales:
        check_req(o in activas_ids and d in activas_ids, f"Relación inválida {o}->{d}")
        relaciones.append({"origen": o, "destino": d, "relacion": r, "fundamento": f})

    # Integrar las 99 entidades extintas / fusionadas / subrogadas de `instituciones_suprimidas.json`
    extintas_ids: set[str] = set()
    for ent in sorted(sup_raw, key=lambda r: r["id"]):
        eid = f"extinta-{ent['id']}"
        check_req(eid not in activas_ids and eid not in extintas_ids, f"ID extinta duplicado: {eid}")
        extintas_ids.add(eid)
        est_sub, suc_id = clasificar_subrogacion(ent)
        if suc_id is not None:
            check_req(suc_id in activas_ids, f"sucesora_id inexistente para {eid}: {suc_id}")
        instituciones.append({
            "id": eid,
            "nombre": ent["nombre"],
            "sigla": ent["id"].upper()[:18],
            "art225": "extintaSubrogada",
            "funcion": "extinta",
            "tipo": "entidadExtinta",
            "nivel_competencia": "centralExclusiva",
            "estado_subrogacion": est_sub,
            "sucesora_id": suc_id,
            "base_constitucional": f"{ent['acto']} (desde {ent['desde']})",
            "ambito_territorial": "historico",
            "url_oficial": None,
            "sucesora_detalle": ent["sucesora"],
            "id_suprimidas_ref": ent["id"],
        })
        if suc_id is not None:
            relaciones.append({
                "origen": eid,
                "destino": suc_id,
                "relacion": "subrogacionLegal",
                "fundamento": ent["acto"],
            })

    instituciones.sort(key=lambda r: r["id"])
    relaciones.sort(key=lambda r: (r["origen"], r["destino"], r["relacion"]))

    por_funcion = collections.Counter(x["funcion"] for x in instituciones)
    por_art225 = collections.Counter(x["art225"] for x in instituciones)
    por_tipo = collections.Counter(x["tipo"] for x in instituciones)
    por_subrog = collections.Counter(x["estado_subrogacion"] for x in instituciones)

    return {
        "schema_version": "1.0.0",
        "corte": "2026-12-15",
        "base_constitucional": "Constitución de la República del Ecuador Arts. 225, 238, 315, 355, 425 y 429",
        "resumen": {
            "total_instituciones": len(instituciones),
            "activas": len(activas_ids),
            "extintas_suprimidas": len(extintas_ids),
            "total_relaciones": len(relaciones),
            "por_art225": dict(sorted(por_art225.items())),
            "por_funcion": dict(sorted(por_funcion.items())),
            "por_tipo": dict(sorted(por_tipo.items())),
            "por_estado_subrogacion": dict(sorted(por_subrog.items())),
        },
        "instituciones": instituciones,
        "relaciones_organicas": relaciones,
    }


def render_lean_instituciones(data: dict) -> str:
    insts = data["instituciones"]
    rels = data["relaciones_organicas"]
    res = data["resumen"]

    n_total = res["total_instituciones"]
    n_activas = res["activas"]
    n_extintas = res["extintas_suprimidas"]
    n_rels = res["total_relaciones"]

    inst_lines = []
    for x in insts:
        suc = f"some {q(x['sucesora_id'])}" if x["sucesora_id"] else "none"
        inst_lines.append(
            "  { "
            f"id := {q(x['id'])}, "
            f"art225 := .{x['art225']}, "
            f"funcion := .{x['funcion']}, "
            f"tipo := .{x['tipo']}, "
            f"nivelCompetencia := .{x['nivel_competencia']}, "
            f"estadoSubrogacion := .{x['estado_subrogacion']}, "
            f"sucesora := {suc}"
            " }"
        )
    inst_block = ",\n".join(inst_lines)

    rel_lines = []
    for r in rels:
        rel_lines.append(
            "  { "
            f"origen := {q(r['origen'])}, "
            f"destino := {q(r['destino'])}, "
            f"relacion := .{r['relacion']}"
            " }"
        )
    rel_block = ",\n".join(rel_lines)

    return f"""import LeyesEc.Jerarquia

/-!
# LeyesEc.Instituciones — Taxonomía y Jerarquía del Estado Ecuatoriano (Art. 225 CRE)

Generado deterministamente por `scripts/generar_instituciones_estado.py` a partir de la
arquitectura constitucional del Art. 225 CRE, COOTAD, LOEP y `lean/datos/instituciones_suprimidas.json`.
No editar a mano.

Formalización pura en Lean 4.36.0 (sin Mathlib, pruebas completas verificadas por el kernel sin axiomas personalizados):
- `{n_total}` instituciones tipadas (`{n_activas}` activas + `{n_extintas}` extintas/subrogadas).
- `{n_rels}` relaciones orgánicas verificadas (dependencia jerárquica, adscripción,
  rectoría sectorial, control/supervisión, autonomía constitucional/GAD, creación de
  empresas públicas y subrogación legal).
- Vínculo formal en kernel `Institucion → List Peldano425` con teoremas sobre:
  - Límites de Empresas Públicas y Agencias Adscritas (0 potestad de peldaños 1–7,
    0 potestad tributaria ni sancionatoria reservada a ley).
  - Separación de funciones y autonomía de GADs (incl. Santo Domingo cantonal y provincial,
    Quito, Guayaquil, Cuenca y Galápagos).
  - Aciclicidad estricta del grafo de dependencia jerárquica y adscripción.
  - Consistencia de control de Contraloría y Superintendencias.
  - Invalidez normativa de entidades extintas sin subrogación.
-/

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Instituciones

open LeyesEc
open LeyesEc.Jerarquia

-- ============================================================================
-- 1. Taxonomía constitucional del Sector Público (Art. 225 CRE)
-- ============================================================================

/-- Clasificación exacta del Sector Público según el Art. 225 de la Constitución del Ecuador. -/
inductive SectorPublicoArt225 where
  | num1_organismosDependenciasFunciones
  | num2_regimenAutonomoDescentralizado
  | num3_organismosEntidadesCreadosPorConstitucionOLey
  | num4_personasJuridicasCreadasPorActoNormativoGAD
  | extintaSubrogada
  deriving DecidableEq, Repr, BEq

/-- Función del Estado o esfera institucional autónoma a la que pertenece la entidad. -/
inductive FuncionEstado where
  | legislativa
  | ejecutiva
  | judicialYJusticiaIndigena
  | transparenciaYControlSocial
  | electoral
  | autonomoConstitucional
  | gobiernoAutonomoDescentralizado
  | regimenEspecialTerritorial
  | sistemaSeguridadSocial
  | bancaPublica
  | educacionSuperiorPublica
  | empresaPublica
  | extinta
  deriving DecidableEq, Repr, BEq

/-- Categoría orgánica fina de cada institución del Estado ecuatoriano. -/
inductive TipoInstitucion where
  | organoLegislativo
  | organoInternoLegislativo
  | presidenciaRepublica
  | vicepresidenciaRepublica
  | ministerioRector
  | secretariaNacional
  | entidadAdscritaAgencia
  | fuerzaPublica
  | corteTribunalJudicial
  | consejoJudicatura
  | organoAutonomoJudicial
  | organoAuxiliarJudicial
  | justiciaIndigena
  | organoTransparenciaControl
  | superintendencia
  | organoElectoral
  | corteConstitucional
  | procuraduriaGeneral
  | autoridadMonetariaFinanciera
  | gadRegional
  | gadProvincial
  | gadDistritoMetropolitano
  | gadMunicipalCantonal
  | gadParroquialRural
  | regimenEspecial
  | empresaPublicaEjecutiva
  | empresaPublicaGAD
  | empresaPublicaUniversitaria
  | institucionSeguridadSocial
  | bancaPublica
  | universidadPublica
  | organismoEducacionSuperior
  | consejoIgualdad
  | entidadExtinta
  deriving DecidableEq, Repr, BEq

/-- Estado de vigencia o subrogación legal de la institución. -/
inductive EstadoSubrogacion where
  | vigenteActiva
  | subrogacionExpresa
  | subrogacionParcial
  | vacioSubrogacion
  deriving DecidableEq, Repr, BEq

/-- Tipo de relación orgánica en el grafo del Estado ecuatoriano. -/
inductive TipoRelacionOrganica where
  | dependenciaJerarquica
  | adscripcion
  | rectoriaSectorial
  | controlYSupervision
  | autonomiaConstitucional
  | autonomiaGAD
  | creacionEmpresaPublica
  | subrogacionLegal
  deriving DecidableEq, Repr, BEq

/-- Registro formal de una institución del Estado ecuatoriano. -/
structure Institucion where
  id : String
  art225 : SectorPublicoArt225
  funcion : FuncionEstado
  tipo : TipoInstitucion
  nivelCompetencia : NivelCompetencia
  estadoSubrogacion : EstadoSubrogacion
  sucesora : Option String
  deriving DecidableEq, Repr, BEq

/-- Arista dirigida del grafo orgánico del Estado ecuatoriano. -/
structure RelacionOrganica where
  origen : String
  destino : String
  relacion : TipoRelacionOrganica
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Potestad normativa por tipo de institución (`TipoInstitucion → List Peldano425`)
-- ============================================================================

/-- Peldaños del Art. 425 CRE que cada tipo de institución está constitucionalmente
    habilitado para emitir.
    - Empresas Públicas y Agencias Adscritas: únicamente actos/resoluciones internas o
      técnicas (peldaños 8–9), jamás leyes, reglamentos generales ni ordenanzas (peldaños 1–7).
    - Entidades Extintas: lista vacía (0 potestad normativa activa). -/
def peldanosEmitibles : TipoInstitucion → List Peldano425
  | .organoLegislativo =>
    [.tratadoConvenioInternacional, .leyOrganica, .leyOrdinaria, .acuerdoResolucion, .actoDecisionPoderPublico]
  | .organoInternoLegislativo =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .presidenciaRepublica =>
    [.decretoReglamento, .acuerdoResolucion, .actoDecisionPoderPublico]
  | .vicepresidenciaRepublica =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .ministerioRector =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .secretariaNacional =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .entidadAdscritaAgencia =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .fuerzaPublica =>
    [.actoDecisionPoderPublico]
  | .corteTribunalJudicial =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .consejoJudicatura =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .organoAutonomoJudicial =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .organoAuxiliarJudicial =>
    [.actoDecisionPoderPublico]
  | .justiciaIndigena =>
    [.actoDecisionPoderPublico]
  | .organoTransparenciaControl =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .superintendencia =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .organoElectoral =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .corteConstitucional =>
    [.constitucion, .acuerdoResolucion, .actoDecisionPoderPublico]
  | .procuraduriaGeneral =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .autoridadMonetariaFinanciera =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .gadRegional =>
    [.normaRegionalOrdenanzaDistrital, .acuerdoResolucion, .actoDecisionPoderPublico]
  | .gadProvincial =>
    [.ordenanza, .acuerdoResolucion, .actoDecisionPoderPublico]
  | .gadDistritoMetropolitano =>
    [.normaRegionalOrdenanzaDistrital, .ordenanza, .acuerdoResolucion, .actoDecisionPoderPublico]
  | .gadMunicipalCantonal =>
    [.ordenanza, .acuerdoResolucion, .actoDecisionPoderPublico]
  | .gadParroquialRural =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .regimenEspecial =>
    [.ordenanza, .acuerdoResolucion, .actoDecisionPoderPublico]
  | .empresaPublicaEjecutiva =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .empresaPublicaGAD =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .empresaPublicaUniversitaria =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .institucionSeguridadSocial =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .bancaPublica =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .universidadPublica =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .organismoEducacionSuperior =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .consejoIgualdad =>
    [.acuerdoResolucion, .actoDecisionPoderPublico]
  | .entidadExtinta =>
    []

/-- Verdadero si una institución de tipo `t` puede emitir el peldaño `p` del Art. 425 CRE. -/
def puedeEmitirPeldano (t : TipoInstitucion) (p : Peldano425) : Bool :=
  (peldanosEmitibles t).contains p

/-- Verdadero si el tipo de institución tiene potestad para crear impuestos nacionales (Art. 301 CRE). -/
def puedeCrearImpuestosNacionales (t : TipoInstitucion) : Bool :=
  t == .organoLegislativo

/-- Verdadero si el tipo de institución puede tipificar infracciones y sanciones legales (Art. 132 num. 2 CRE). -/
def puedeTipificarInfraccionesLegales (t : TipoInstitucion) : Bool :=
  t == .organoLegislativo

/-- Verdadero si una institución `inst` puede emitir válidamente una norma de tipo `tc`
    en la materia `m` y con reserva `r` (Arts. 132, 225, 226, 238, 301, 315, 425 y 436 CRE).
    La Corte Constitucional emite `.sentenciaCC` vinculante (Art. 436), jamás reforma el texto
    constitucional (`.constitucion`) por sí sola. -/
def emisionInstitucionalValida (inst : Institucion) (tc : TipoCuerpoNormativo)
    (m : MateriaCompetencial) (r : MateriaReservaLey) (iniciativaEjecutiva : Bool) : Bool :=
  inst.estadoSubrogacion == .vigenteActiva &&
  tc != .constitucion &&
  (tc != .sentenciaCC || inst.tipo == .corteConstitucional) &&
  puedeEmitirPeldano inst.tipo (peldanoDeTipo tc) &&
  cumpleReservaLey tc r iniciativaEjecutiva &&
  (tc == .sentenciaCC || esCompetentePara inst.nivelCompetencia m)

/-- Verdadero si una institución está sujeta al control de la Contraloría General del Estado (Art. 211 CRE). -/
def sujetaAControlCGE (inst : Institucion) : Bool :=
  inst.estadoSubrogacion == .vigenteActiva && inst.art225 != .extintaSubrogada

-- ============================================================================
-- 3. Catálogo completo del Estado Ecuatoriano y Grafo de Relaciones Orgánicas
-- ============================================================================

/-- Catálogo canónico de `{n_total}` instituciones (`{n_activas}` activas + `{n_extintas}` extintas/subrogadas). -/
def catalogoInstituciones : List Institucion := [
{inst_block}
]

/-- Grafo canónico de `{n_rels}` relaciones orgánicas del Estado ecuatoriano. -/
def relacionesOrganicas : List RelacionOrganica := [
{rel_block}
]

/-- Busca una institución por su identificador canónico. -/
def buscarInstitucion (id : String) : Option Institucion :=
  catalogoInstituciones.find? (fun i => i.id == id)

/-- Lista de IDs de instituciones ordenados estrictamente en UTF-8. -/
def idsInstituciones : List String :=
  catalogoInstituciones.map (·.id)

/-- Verifica que todas las aristas de `relacionesOrganicas` referencian IDs existentes,
    sin auto-bucles y con subrogaciones apuntando siempre a entidades activas. -/
def relacionesIntegras (insts : List Institucion) (rels : List RelacionOrganica) : Bool :=
  let ids := insts.map (·.id)
  let activas := (insts.filter (fun i => i.estadoSubrogacion == .vigenteActiva)).map (·.id)
  rels.all fun r =>
    r.origen != r.destino &&
    ids.contains r.origen &&
    ids.contains r.destino &&
    (r.relacion != .subrogacionLegal || activas.contains r.destino)

/-- Aristas estrictas de subordinación (`dependenciaJerarquica` y `adscripcion`). -/
def esAristaSubordinacion (r : RelacionOrganica) : Bool :=
  r.relacion == .dependenciaJerarquica || r.relacion == .adscripcion

/-- Recorre padres de subordinación con combustible acotado; devuelve `true` si llega a una raíz
    en menos de `fuel` pasos sin repetir nodos (certifica aciclicidad). -/
def cadenaSubordinacionAciclica (edges : List (String × String)) : Nat → List String → String → Bool
  | 0, _, _ => false
  | fuel + 1, visitados, actual =>
    if visitados.contains actual then false
    else
      let padres := (edges.filter (fun e => e.1 == actual)).map (·.2)
      padres.all (fun p => cadenaSubordinacionAciclica edges fuel (actual :: visitados) p)

/-- Verifica aciclicidad global del subgrafo de dependencia jerárquica y adscripción. -/
def grafoSubordinacionAciclico (insts : List Institucion) (rels : List RelacionOrganica) : Bool :=
  let edges := (rels.filter esAristaSubordinacion).map (fun r => (r.origen, r.destino))
  insts.all (fun i => cadenaSubordinacionAciclica edges 16 [] i.id)

/-- Verdadero si todas las Empresas Públicas y Agencias Adscritas del catálogo
    cumplen prohibición de emitir peldaños 1–7, impuestos e infracciones legales. -/
def limitesEmpresasYAgenciasCumplidos (insts : List Institucion) : Bool :=
  let peldanosProhibidos : List Peldano425 := [
    .constitucion, .tratadoConvenioInternacional, .leyOrganica, .leyOrdinaria,
    .normaRegionalOrdenanzaDistrital, .decretoReglamento, .ordenanza
  ]
  insts.all fun i =>
    match i.tipo with
    | .empresaPublicaEjecutiva | .empresaPublicaGAD | .empresaPublicaUniversitaria | .entidadAdscritaAgencia =>
      peldanosProhibidos.all (fun p => !puedeEmitirPeldano i.tipo p) &&
      !puedeCrearImpuestosNacionales i.tipo &&
      !puedeTipificarInfraccionesLegales i.tipo
    | _ => true

/-- Verdadero si ninguna entidad extinta del catálogo posee potestad normativa activa. -/
def extintasSinPotestadActiva (insts : List Institucion) : Bool :=
  insts.all fun i =>
    if i.tipo == .entidadExtinta then
      i.estadoSubrogacion != .vigenteActiva && (peldanosEmitibles i.tipo).isEmpty
    else true

/-- Verdadero si toda entidad con `sucesora = some s` apunta a una institución activa existente. -/
def subrogacionesCoherentes (insts : List Institucion) : Bool :=
  insts.all fun i =>
    match i.sucesora with
    | none => true
    | some s =>
      match insts.find? (fun j => j.id == s) with
      | some tgt => tgt.estadoSubrogacion == .vigenteActiva
      | none => false

-- ============================================================================
-- 4. Teoremas certificados en el kernel de Lean 4
-- ============================================================================

theorem catalogo_instituciones_conteo_exacto :
    catalogoInstituciones.length = {n_total} := by
  decide +kernel

theorem catalogo_instituciones_activas_y_extintas :
    (catalogoInstituciones.filter (fun i => i.estadoSubrogacion == .vigenteActiva)).length = {n_activas} ∧
    (catalogoInstituciones.filter (fun i => i.tipo == .entidadExtinta)).length = {n_extintas} := by
  decide +kernel

theorem catalogo_instituciones_ids_ordenados_y_unicos :
    estrictamenteOrdenadaStr idsInstituciones = true := by
  decide +kernel

theorem relaciones_organicas_conteo_e_integridad :
    relacionesOrganicas.length = {n_rels} ∧
    relacionesIntegras catalogoInstituciones relacionesOrganicas = true := by
  decide +kernel

theorem grafo_subordinacion_aciclico_certificado :
    grafoSubordinacionAciclico catalogoInstituciones relacionesOrganicas = true := by
  decide +kernel

theorem empresas_publicas_y_agencias_sin_potestad_peldanos_1_a_7 :
    limitesEmpresasYAgenciasCumplidos catalogoInstituciones = true := by
  decide +kernel

theorem extintas_sin_potestad_normativa_activa :
    extintasSinPotestadActiva catalogoInstituciones = true := by
  decide +kernel

theorem subrogaciones_apuntan_a_activas :
    subrogacionesCoherentes catalogoInstituciones = true := by
  decide +kernel

theorem empresa_publica_no_puede_crear_impuestos_ni_ordenanzas :
    puedeEmitirPeldano .empresaPublicaGAD .ordenanza = false ∧
    puedeEmitirPeldano .empresaPublicaEjecutiva .decretoReglamento = false ∧
    puedeCrearImpuestosNacionales .empresaPublicaEjecutiva = false ∧
    puedeCrearImpuestosNacionales .empresaPublicaGAD = false ∧
    puedeTipificarInfraccionesLegales .empresaPublicaEjecutiva = false := by
  decide +kernel

theorem agencia_adscrita_no_puede_emitir_ley_ni_reglamento :
    puedeEmitirPeldano .entidadAdscritaAgencia .leyOrganica = false ∧
    puedeEmitirPeldano .entidadAdscritaAgencia .leyOrdinaria = false ∧
    puedeEmitirPeldano .entidadAdscritaAgencia .decretoReglamento = false ∧
    puedeCrearImpuestosNacionales .entidadAdscritaAgencia = false := by
  decide +kernel

theorem ministerio_no_invade_competencia_exclusiva_gad_cantonal :
    (match buscarInstitucion "ministerio-infraestructura-tecnologia" with
    | some min =>
      !emisionInstitucionalValida min .acuerdoMinisterial .usoSueloTransitoAguaCantonal .ninguna true &&
      !puedeEmitirPeldano min.tipo .leyOrdinaria &&
      !puedeEmitirPeldano min.tipo .ordenanza
    | none => false) = true := by
  decide +kernel

theorem santo_domingo_gads_y_empresas_presentes_y_tipados :
    ((match buscarInstitucion "gad-provincial-santo-domingo-tsachilas" with
      | some g => g.tipo == .gadProvincial && puedeEmitirPeldano g.tipo .ordenanza
      | none => false) &&
    (match buscarInstitucion "gad-municipal-santo-domingo" with
      | some g => g.tipo == .gadMunicipalCantonal &&
                  emisionInstitucionalValida g .ordenanzaCantonal .usoSueloTransitoAguaCantonal .tasasContribucionesEspecialesGAD true
      | none => false) &&
    (match buscarInstitucion "ep-emapa-sd" with
      | some e => e.tipo == .empresaPublicaGAD && !puedeEmitirPeldano e.tipo .ordenanza
      | none => false) &&
    (match buscarInstitucion "ep-epmt-sd" with
      | some e => e.tipo == .empresaPublicaGAD && !puedeCrearImpuestosNacionales e.tipo
      | none => false)) = true := by
  decide +kernel

theorem contraloria_controla_todas_instituciones_activas_art225 :
    catalogoInstituciones.all (fun i =>
      if i.estadoSubrogacion == .vigenteActiva then sujetaAControlCGE i else !sujetaAControlCGE i) = true := by
  decide +kernel

theorem superintendencias_sin_potestad_legislativa :
    puedeEmitirPeldano .superintendencia .leyOrganica = false ∧
    puedeEmitirPeldano .superintendencia .leyOrdinaria = false ∧
    puedeEmitirPeldano .superintendencia .decretoReglamento = false ∧
    puedeTipificarInfraccionesLegales .superintendencia = false := by
  decide +kernel

theorem entidad_extinta_emision_siempre_invalida :
    (match buscarInstitucion "extinta-congreso-nacional" with
    | some ext =>
      !emisionInstitucionalValida ext .leyOrdinaria .planificacionNacional .ninguna true
    | none => false) = true := by
  decide +kernel

theorem pge_y_vicepresidencia_sin_potestad_constitucional_ni_reglamentaria :
    ((match buscarInstitucion "procuraduria-general-estado" with
      | some pge =>
        !puedeEmitirPeldano pge.tipo .constitucion &&
        !emisionInstitucionalValida pge .sentenciaCC .controlConstitucional .ninguna true
      | none => false) &&
    (match buscarInstitucion "vicepresidencia-republica" with
      | some vp => !puedeEmitirPeldano vp.tipo .decretoReglamento
      | none => false) &&
    (match buscarInstitucion "corte-constitucional" with
      | some cc =>
        emisionInstitucionalValida cc .sentenciaCC .controlConstitucional .ninguna true &&
        !emisionInstitucionalValida cc .constitucion .controlConstitucional .ninguna true
      | none => false)) = true := by
  decide +kernel

end LeyesEc.Instituciones
"""


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(description="Genera fuentes/instituciones_estado.json y lean/LeyesEc/Instituciones.lean")
    ap.add_argument("--verificar", action="store_true", help="Verifica determinismo byte a byte sin sobreescribir")
    args = ap.parse_args(argv)

    data = construir_registro_instituciones(ROOT)
    json_txt = json.dumps(data, ensure_ascii=False, indent=2) + "\n"
    lean_txt = render_lean_instituciones(data)

    json_path = ROOT / "fuentes" / "instituciones_estado.json"
    lean_path = ROOT / "lean" / "LeyesEc" / "Instituciones.lean"

    if args.verificar:
        check_req(json_path.exists() and json_path.read_text(encoding="utf-8") == json_txt,
                  "fuentes/instituciones_estado.json desactualizado")
        check_req(lean_path.exists() and lean_path.read_text(encoding="utf-8") == lean_txt,
                  "lean/LeyesEc/Instituciones.lean desactualizado")
        print(
            f"OK verificar instituciones: {data['resumen']['total_instituciones']} "
            f"({data['resumen']['activas']} activas + {data['resumen']['extintas_suprimidas']} extintas), "
            f"{data['resumen']['total_relaciones']} relaciones"
        )
        return 0

    json_path.write_text(json_txt, encoding="utf-8")
    lean_path.write_text(lean_txt, encoding="utf-8")
    print(
        f"Generados fuentes/instituciones_estado.json y lean/LeyesEc/Instituciones.lean: "
        f"{data['resumen']['total_instituciones']} instituciones "
        f"({data['resumen']['activas']} activas + {data['resumen']['extintas_suprimidas']} extintas), "
        f"{data['resumen']['total_relaciones']} relaciones"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
