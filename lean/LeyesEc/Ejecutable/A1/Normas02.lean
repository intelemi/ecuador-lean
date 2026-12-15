-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Corpus.C05
import LeyesEc.Corpus.C06
import LeyesEc.Corpus.C10
import LeyesEc.Corpus.C11
import LeyesEc.Corpus.C12
import LeyesEc.Corpus.C13

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Ejecutable.A1.Normas02

open LeyesEc.Ejecutable

def modelo_codigo_tributario : ModeloNorma :=
  { slug := "codigo-tributario"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 392
    totalUnidadesVigentes := 305
    articulosEjecutables := ["art-11-1", "art-21", "art-22", "art-24", "art-28", "art-30-1", "art-30-3", "art-30-4", "art-30-7", "art-41", "art-43", "art-49-1", "art-55", "art-56", "art-56-innum-1", "art-56-3", "art-56-7", "art-56-8", "art-63", "art-69", "art-78", "art-79", "art-80", "art-90", "art-91-1", "art-92", "art-94", "art-94-innum-1", "art-95", "art-99", "art-101", "art-103", "art-110", "art-114", "art-114-1-innum-1", "art-115", "art-120", "art-123", "art-126", "art-129", "art-130", "art-132", "art-135", "art-136", "art-137", "art-141", "art-142", "art-143-innum-1", "art-144", "art-145", "art-147", "art-151", "art-153", "art-155", "art-156", "art-157", "art-160", "art-161", "art-168", "art-169", "art-170", "art-171", "art-176", "art-177", "art-180", "art-181", "art-183", "art-185", "art-186", "art-188", "art-189", "art-191", "art-192", "art-197", "art-200", "art-201", "art-202", "art-203", "art-206", "art-207", "art-209", "art-214", "art-216", "art-279", "art-286", "art-287", "art-288", "art-295", "art-301", "art-302", "art-304", "art-305", "art-305-innum-1", "art-308", "art-329-innum-1", "art-329-innum-5", "art-329-innum-6", "art-340", "art-341", "art-349", "art-351-innum-1", "art-363", "disposicion-general-primera-2", "disposicion-transitoria-unica"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-17", "art-18", "art-19", "art-20", "art-23", "art-25", "art-26", "art-27", "art-29", "art-30", "art-30-2", "art-30-5", "art-30-6", "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39", "art-40", "art-42", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-50", "art-51", "art-52", "art-52-1", "art-53", "art-54", "art-56-1", "art-56-2", "art-56-4", "art-56-5", "art-56-6", "art-56-9", "art-56-10", "art-56-11", "art-56-12", "art-56-13", "art-56-14", "art-56-15", "art-56-16", "art-57", "art-58", "art-59", "art-60", "art-61", "art-62", "art-64", "art-65", "art-66", "art-67", "art-68", "art-70", "art-71", "art-71-innum-1", "art-72", "art-73", "art-74", "art-75", "art-76", "art-77", "art-81", "art-82", "art-83", "art-84", "art-85", "art-86", "art-86-innum-1", "art-86-innum-2", "art-87", "art-88", "art-89", "art-91", "art-93", "art-96", "art-97", "art-98", "art-100", "art-104", "art-105", "art-106", "art-107", "art-108", "art-109", "art-111", "art-112", "art-113", "art-114-1", "art-116", "art-117", "art-118", "art-119", "art-121", "art-122", "art-124", "art-125", "art-127", "art-128", "art-131", "art-133", "art-134", "art-138", "art-139", "art-140", "art-143", "art-147-innum-1", "art-148", "art-149", "art-150", "art-152", "art-154", "art-158", "art-159", "art-162", "art-163", "art-164", "art-165", "art-166", "art-167", "art-172", "art-173", "art-174", "art-175", "art-178", "art-179", "art-182", "art-184", "art-187", "art-190", "art-193", "art-194", "art-195", "art-196", "art-198", "art-199", "art-204", "art-205", "art-208", "art-210", "art-211", "art-212", "art-217", "art-227", "art-289", "art-290", "art-297", "art-298", "art-303", "art-306", "art-307", "art-309", "art-310", "art-311", "art-312", "art-313", "art-314", "art-315", "art-316", "art-317", "art-321", "art-322", "art-323", "art-329", "art-329-innum-2", "art-329-innum-4", "art-329-innum-7", "art-329-innum-8", "art-338", "art-348", "art-351", "art-352", "art-355", "art-362", "art-364", "disposicion-general-primera", "disposicion-general-segunda"]
    articulosEstructurales := ["art-9", "art-16", "art-222-a"]
    reglas := [
      ⟨"codigo-tributario:art-11-1:001", "art-11-1", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"codigo-tributario:art-21:001", "art-21", .plazo, "institucion_financiera", .diasHabiles, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-tributario:art-21:002", "art-21", .plazo, "institucion_financiera", .diasHabiles, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-tributario:art-22:001", "art-22", .plazo, "institucion_financiera", .diasHabiles, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, true, "exacto"⟩,
      ⟨"codigo-tributario:art-24:001", "art-24", .obligacion, "contribuyente", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-tributario:art-28:001", "art-28", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-tributario:art-28:002", "art-28", .plazo, "administracion", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-tributario:art-30-1:001", "art-30-1", .obligacion, "contribuyente", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-tributario:art-30-3:001", "art-30-3", .obligacion, "contribuyente", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-tributario:art-30-4:001", "art-30-4", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-tributario:art-30-7:001", "art-30-7", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-tributario:art-41:001", "art-41", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-tributario:art-43:001", "art-43", .tasa, "general", .puntosBase, (some ⟨.eq, 300, 1⟩), (some ⟨.eq, 300, 1⟩), false, true, "exacto"⟩,
      ⟨"codigo-tributario:art-49-1:001", "art-49-1", .tasa, "general", .puntosBase, (some ⟨.eq, 7500, 1⟩), (some ⟨.eq, 7500, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-tributario:art-49-1:002", "art-49-1", .plazo, "general", .diasHabiles, none, (some ⟨.le, 7, 1⟩), false, false, "dentro de"⟩,
      ⟨"codigo-tributario:art-55:001", "art-55", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, true, "exacto"⟩,
      ⟨"codigo-tributario:art-56:001", "art-56", .plazo, "general", .anios, (some ⟨.gt, 2, 1⟩), none, false, true, "más de"⟩,
      ⟨"codigo-tributario:art-56-innum-1:001", "art-56-innum-1", .umbral, "general", .sbu, none, (some ⟨.le, 100, 1⟩), false, false, "hasta"⟩,
      ⟨"codigo-tributario:art-56-innum-1:002", "art-56-innum-1", .umbral, "general", .sbu, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-tributario:art-56-3:001", "art-56-3", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-tributario:art-56-7:001", "art-56-7", .tasa, "contribuyente", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, true, "exacto"⟩,
      ⟨"codigo-tributario:art-56-8:001", "art-56-8", .obligacion, "contribuyente", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-tributario:art-63:001", "art-63", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-tributario:art-69:001", "art-69", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-tributario:art-78:001", "art-78", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, true, "dentro de"⟩,
      ⟨"codigo-tributario:art-79:001", "art-79", .plazo, "general", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, true, "dentro de"⟩,
      ⟨"codigo-tributario:art-80:001", "art-80", .plazo, "administracion", .diasHabiles, (some ⟨.eq, 8, 1⟩), (some ⟨.eq, 8, 1⟩), false, true, "exacto"⟩,
      ⟨"codigo-tributario:art-90:001", "art-90", .tasa, "contribuyente", .puntosBase, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, true, "exacto"⟩,
      ⟨"codigo-tributario:art-91-1:001", "art-91-1", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-tributario:art-92:001", "art-92", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-tributario:art-94:001", "art-94", .plazo, "contribuyente", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-tributario:art-94:002", "art-94", .plazo, "contribuyente", .anios, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-tributario:art-94:003", "art-94", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-tributario:art-94-innum-1:001", "art-94-innum-1", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 30, 1⟩), false, true, "dentro de"⟩,
      ⟨"codigo-tributario:art-95:001", "art-95", .plazo, "general", .diasHabiles, none, (some ⟨.le, 20, 1⟩), false, false, "dentro de"⟩,
      ⟨"codigo-tributario:art-95:002", "art-95", .plazo, "general", .diasHabiles, (some ⟨.gt, 15, 1⟩), none, false, false, "más de"⟩,
      ⟨"codigo-tributario:art-95:003", "art-95", .plazo, "general", .anios, none, (some ⟨.lt, 1, 1⟩), false, false, "menos de"⟩,
      ⟨"codigo-tributario:art-95:004", "art-95", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "no más de"⟩,
      ⟨"codigo-tributario:art-95:005", "art-95", .plazo, "contribuyente", .anios, (some ⟨.gt, 1, 1⟩), none, false, false, "mayor"⟩,
      ⟨"codigo-tributario:art-99:001", "art-99", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-tributario:art-101:001", "art-101", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-tributario:art-103:001", "art-103", .sancion, "administracion", .centavosUsd, (some ⟨.ge, 3000, 1⟩), (some ⟨.le, 150000, 1⟩), false, true, "rango"⟩,
      ⟨"codigo-tributario:art-110:001", "art-110", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-tributario:art-114:001", "art-114", .plazo, "contribuyente", .horas, none, (some ⟨.le, 24, 1⟩), false, false, "dentro de"⟩,
      ⟨"codigo-tributario:art-114:002", "art-114", .plazo, "general", .diasHabiles, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-tributario:art-114-1-innum-1:001", "art-114-1-innum-1", .obligacion, "contribuyente", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-tributario:art-115:001", "art-115", .plazo, "general", .diasHabiles, none, (some ⟨.le, 20, 1⟩), false, false, "dentro de"⟩,
      ⟨"codigo-tributario:art-115:002", "art-115", .plazo, "administracion", .horas, (some ⟨.eq, 48, 1⟩), (some ⟨.eq, 48, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-tributario:art-120:001", "art-120", .plazo, "general", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, true, "exacto"⟩,
      ⟨"codigo-tributario:art-123:001", "art-123", .plazo, "contribuyente", .diasHabiles, none, (some ⟨.le, 120, 1⟩), false, false, "como máximo"⟩,
      ⟨"codigo-tributario:art-123:002", "art-123", .plazo, "contribuyente", .diasHabiles, none, (some ⟨.le, 20, 1⟩), false, false, "dentro de"⟩,
      ⟨"codigo-tributario:art-126:001", "art-126", .plazo, "general", .diasHabiles, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, true, "exacto"⟩,
      ⟨"codigo-tributario:art-129:001", "art-129", .plazo, "general", .diasHabiles, none, (some ⟨.le, 30, 1⟩), false, true, "no exceder"⟩,
      ⟨"codigo-tributario:art-130:001", "art-130", .plazo, "general", .diasHabiles, (some ⟨.ge, 20, 1⟩), none, false, true, "hasta_antes"⟩,
      ⟨"codigo-tributario:art-132:001", "art-132", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 120, 1⟩), false, false, "como máximo"⟩,
      ⟨"codigo-tributario:art-132:002", "art-132", .plazo, "general", .diasHabiles, none, (some ⟨.le, 60, 1⟩), false, false, "como máximo"⟩,
      ⟨"codigo-tributario:art-132:003", "art-132", .plazo, "general", .diasHabiles, none, (some ⟨.le, 90, 1⟩), false, false, "no más de"⟩,
      ⟨"codigo-tributario:art-132:004", "art-132", .plazo, "general", .diasHabiles, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-tributario:art-135:001", "art-135", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-tributario:art-136:001", "art-136", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-tributario:art-137:001", "art-137", .plazo, "general", .diasHabiles, none, (some ⟨.le, 30, 1⟩), false, true, "dentro de"⟩,
      ⟨"codigo-tributario:art-141:001", "art-141", .plazo, "contribuyente", .diasHabiles, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-tributario:art-141:002", "art-141", .plazo, "contribuyente", .diasHabiles, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-tributario:art-142:001", "art-142", .sancion, "general", .centavosUsd, (some ⟨.ge, 4000, 1⟩), (some ⟨.le, 40000, 1⟩), false, true, "rango"⟩,
      ⟨"codigo-tributario:art-143-innum-1:001", "art-143-innum-1", .plazo, "general", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, true, "exacto"⟩,
      ⟨"codigo-tributario:art-144:001", "art-144", .plazo, "administracion", .diasHabiles, (some ⟨.ge, 5, 1⟩), (some ⟨.le, 20, 1⟩), false, true, "no menor"⟩,
      ⟨"codigo-tributario:art-145:001", "art-145", .plazo, "general", .anios, (some ⟨.gt, 1, 1⟩), none, false, false, "más de"⟩,
      ⟨"codigo-tributario:art-145:002", "art-145", .plazo, "general", .diasHabiles, (some ⟨.ge, 30, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"codigo-tributario:art-145:003", "art-145", .plazo, "general", .anios, none, (some ⟨.lt, 5, 1⟩), false, false, "no cumplido"⟩,
      ⟨"codigo-tributario:art-147:001", "art-147", .plazo, "general", .diasHabiles, none, (some ⟨.le, 180, 1⟩), false, true, "dentro de"⟩,
      ⟨"codigo-tributario:art-151:001", "art-151", .plazo, "general", .diasHabiles, (some ⟨.eq, 8, 1⟩), (some ⟨.eq, 8, 1⟩), false, true, "exacto"⟩,
      ⟨"codigo-tributario:art-153:001", "art-153", .plazo, "general", .meses, none, (some ⟨.le, 24, 1⟩), false, false, "hasta"⟩,
      ⟨"codigo-tributario:art-153:002", "art-153", .tasa, "general", .puntosBase, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-tributario:art-155:001", "art-155", .tasa, "general", .puntosBase, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, true, "exacto"⟩,
      ⟨"codigo-tributario:art-156:001", "art-156", .plazo, "general", .diasHabiles, (some ⟨.eq, 20, 1⟩), (some ⟨.eq, 20, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-tributario:art-156:002", "art-156", .plazo, "contribuyente", .diasHabiles, none, (some ⟨.le, 20, 1⟩), false, false, "hasta"⟩,
      ⟨"codigo-tributario:art-157:001", "art-157", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 10, 1⟩), false, true, "dentro de"⟩,
      ⟨"codigo-tributario:art-160:001", "art-160", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-tributario:art-161:001", "art-161", .plazo, "general", .diasHabiles, none, (some ⟨.le, 20, 1⟩), false, true, "dentro de"⟩,
      ⟨"codigo-tributario:art-168:001", "art-168", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-tributario:art-169:001", "art-169", .plazo, "general", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, true, "dentro de"⟩,
      ⟨"codigo-tributario:art-170:001", "art-170", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-tributario:art-171:001", "art-171", .plazo, "general", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, true, "dentro de"⟩,
      ⟨"codigo-tributario:art-176:001", "art-176", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, true, "dentro de"⟩,
      ⟨"codigo-tributario:art-177:001", "art-177", .plazo, "general", .diasHabiles, (some ⟨.ge, 10, 1⟩), none, false, true, "no menor"⟩,
      ⟨"codigo-tributario:art-180:001", "art-180", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"codigo-tributario:art-181:001", "art-181", .plazo, "general", .diasHabiles, none, (some ⟨.le, 2, 1⟩), false, false, "dentro de"⟩,
      ⟨"codigo-tributario:art-181:002", "art-181", .plazo, "general", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "no mayor de"⟩,
      ⟨"codigo-tributario:art-183:001", "art-183", .plazo, "general", .diasHabiles, none, (some ⟨.le, 30, 1⟩), false, true, "dentro de"⟩,
      ⟨"codigo-tributario:art-185:001", "art-185", .tasa, "general", .puntosBase, (some ⟨.eq, 7500, 1⟩), (some ⟨.eq, 7500, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-tributario:art-185:002", "art-185", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-tributario:art-186:001", "art-186", .plazo, "general", .horas, (some ⟨.ge, 15, 1⟩), (some ⟨.le, 18, 1⟩), false, true, "rango"⟩,
      ⟨"codigo-tributario:art-188:001", "art-188", .tasa, "institucion_financiera", .puntosBase, (some ⟨.ge, 1000, 1⟩), none, true, false, "al menos"⟩,
      ⟨"codigo-tributario:art-188:002", "art-188", .tasa, "general", .puntosBase, none, (some ⟨.lt, 20000, 3⟩), true, false, "menos de"⟩,
      ⟨"codigo-tributario:art-188:003", "art-188", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-tributario:art-188:004", "art-188", .plazo, "general", .anios, (some ⟨.gt, 5, 1⟩), none, false, false, "mayor"⟩,
      ⟨"codigo-tributario:art-189:001", "art-189", .plazo, "general", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, true, "dentro de"⟩,
      ⟨"codigo-tributario:art-191:001", "art-191", .plazo, "general", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, false, "dentro de"⟩,
      ⟨"codigo-tributario:art-191:002", "art-191", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, false, "dentro de"⟩,
      ⟨"codigo-tributario:art-191:003", "art-191", .plazo, "general", .horas, none, (some ⟨.le, 48, 1⟩), false, false, "dentro de"⟩,
      ⟨"codigo-tributario:art-191:004", "art-191", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 10, 1⟩), false, false, "dentro de"⟩,
      ⟨"codigo-tributario:art-192:001", "art-192", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"codigo-tributario:art-192:002", "art-192", .plazo, "contribuyente", .diasHabiles, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-tributario:art-197:001", "art-197", .tasa, "general", .puntosBase, (some ⟨.ge, 2000, 1⟩), none, false, true, "como mínimo tras"⟩,
      ⟨"codigo-tributario:art-200:001", "art-200", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-tributario:art-201:001", "art-201", .plazo, "general", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, true, "dentro de"⟩,
      ⟨"codigo-tributario:art-202:001", "art-202", .plazo, "general", .horas, (some ⟨.eq, 24, 1⟩), (some ⟨.eq, 24, 1⟩), false, true, "exacto"⟩,
      ⟨"codigo-tributario:art-203:001", "art-203", .tasa, "general", .puntosBase, none, (some ⟨.le, 5000, 1⟩), false, true, "hasta"⟩,
      ⟨"codigo-tributario:art-206:001", "art-206", .prohibicion, "administracion", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"codigo-tributario:art-207:001", "art-207", .plazo, "juez", .meses, none, (some ⟨.le, 6, 1⟩), false, true, "dentro de"⟩,
      ⟨"codigo-tributario:art-209:001", "art-209", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 3, 1⟩), false, true, "dentro de"⟩,
      ⟨"codigo-tributario:art-214:001", "art-214", .plazo, "general", .diasHabiles, none, (some ⟨.le, 20, 1⟩), false, true, "dentro de"⟩,
      ⟨"codigo-tributario:art-216:001", "art-216", .sancion, "juez", .centavosUsd, (some ⟨.ge, 2000, 1⟩), (some ⟨.le, 40000, 1⟩), false, true, "rango"⟩,
      ⟨"codigo-tributario:art-279:001", "art-279", .plazo, "juez", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, true, "dentro de"⟩,
      ⟨"codigo-tributario:art-286:001", "art-286", .plazo, "juez", .horas, none, (some ⟨.le, 48, 1⟩), false, true, "dentro de"⟩,
      ⟨"codigo-tributario:art-287:001", "art-287", .plazo, "general", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, true, "exacto"⟩,
      ⟨"codigo-tributario:art-288:001", "art-288", .plazo, "general", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, true, "exacto"⟩,
      ⟨"codigo-tributario:art-295:001", "art-295", .plazo, "general", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, true, "exacto"⟩,
      ⟨"codigo-tributario:art-301:001", "art-301", .plazo, "juez", .horas, none, (some ⟨.le, 48, 1⟩), false, true, "dentro de"⟩,
      ⟨"codigo-tributario:art-302:001", "art-302", .plazo, "juez", .diasHabiles, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-tributario:art-302:002", "art-302", .plazo, "general", .diasHabiles, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-tributario:art-304:001", "art-304", .sancion, "general", .centavosUsd, (some ⟨.ge, 4000, 1⟩), (some ⟨.le, 40000, 1⟩), false, true, "rango"⟩,
      ⟨"codigo-tributario:art-305:001", "art-305", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, true, "exacto"⟩,
      ⟨"codigo-tributario:art-305-innum-1:001", "art-305-innum-1", .plazo, "contribuyente", .anios, none, (some ⟨.le, 3, 1⟩), false, true, "no más de"⟩,
      ⟨"codigo-tributario:art-308:001", "art-308", .plazo, "general", .diasHabiles, none, (some ⟨.le, 60, 1⟩), false, true, "no mayor"⟩,
      ⟨"codigo-tributario:art-329-innum-1:001", "art-329-innum-1", .plazo, "general", .meses, none, (some ⟨.le, 3, 1⟩), false, true, "limitado a"⟩,
      ⟨"codigo-tributario:art-329-innum-5:001", "art-329-innum-5", .sancion, "general", .anios, (some ⟨.ge, 1, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"codigo-tributario:art-329-innum-6:001", "art-329-innum-6", .plazo, "general", .diasHabiles, none, (some ⟨.le, 30, 1⟩), false, true, "limitado a"⟩,
      ⟨"codigo-tributario:art-340:001", "art-340", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, true, "exacto"⟩,
      ⟨"codigo-tributario:art-341:001", "art-341", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, true, "exacto"⟩,
      ⟨"codigo-tributario:art-349:001", "art-349", .sancion, "trabajador", .sbu, (some ⟨.ge, 6, 1⟩), none, false, false, "no inferior"⟩,
      ⟨"codigo-tributario:art-349:002", "art-349", .sancion, "trabajador", .sbu, none, (some ⟨.le, 300, 1⟩), false, false, "no exceder"⟩,
      ⟨"codigo-tributario:art-351-innum-1:001", "art-351-innum-1", .sancion, "trabajador", .sbu, (some ⟨.ge, 6, 1⟩), none, false, false, "no inferior"⟩,
      ⟨"codigo-tributario:art-351-innum-1:002", "art-351-innum-1", .sancion, "trabajador", .sbu, none, (some ⟨.le, 200, 1⟩), false, false, "no exceder"⟩,
      ⟨"codigo-tributario:art-363:001", "art-363", .plazo, "general", .diasHabiles, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, true, "exacto"⟩,
      ⟨"codigo-tributario:disposicion-general-primera-2:001", "disposicion-general-primera-2", .umbral, "trabajador", .sbu, none, (some ⟨.le, 100, 1⟩), false, false, "no exceda"⟩,
      ⟨"codigo-tributario:disposicion-general-primera-2:002", "disposicion-general-primera-2", .plazo, "trabajador", .anios, (some ⟨.ge, 1, 1⟩), none, false, false, "o más"⟩,
      ⟨"codigo-tributario:disposicion-transitoria-unica:001", "disposicion-transitoria-unica", .plazo, "general", .diasHabiles, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, true, "exacto"⟩
    ]
  }

def modelo_decreto_ley_de_urgencia_economica_de_creacion_del_impuesto_redimi : ModeloNorma :=
  { slug := "decreto-ley-de-urgencia-economica-de-creacion-del-impuesto-redimi"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 16
    totalUnidadesVigentes := 16
    articulosEjecutables := ["art-7", "art-9", "art-13", "disposicion-transitoria-primera"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-8", "art-10", "art-11", "art-12"]
    articulosEstructurales := ["disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := [
      ⟨"decreto-ley-de-urgencia-economica-de-creacion-del-impuesto-redimi:art-7:001", "art-7", .umbral, "general", .centavosUsd, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, true, "exacto"⟩,
      ⟨"decreto-ley-de-urgencia-economica-de-creacion-del-impuesto-redimi:art-9:001", "art-9", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"decreto-ley-de-urgencia-economica-de-creacion-del-impuesto-redimi:art-13:001", "art-13", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"decreto-ley-de-urgencia-economica-de-creacion-del-impuesto-redimi:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .diasHabiles, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, true, "exacto"⟩
    ]
  }

def modelo_ley_de_condonacion_de_tributos_intereses_de_mora_y_multas_por_ob : ModeloNorma :=
  { slug := "ley-de-condonacion-de-tributos-intereses-de-mora-y-multas-por-ob"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 9
    totalUnidadesVigentes := 9
    articulosEjecutables := ["art-1", "art-2", "art-4"]
    articulosL4 := ["art-3", "art-5", "art-6", "art-7", "disposicion-general-unica"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-condonacion-de-tributos-intereses-de-mora-y-multas-por-ob:art-1:001", "art-1", .tasa, "administracion", .puntosBase, none, (some ⟨.le, 10000, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-de-condonacion-de-tributos-intereses-de-mora-y-multas-por-ob:art-2:001", "art-2", .plazo, "general", .anios, (some ⟨.gt, 5, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-de-condonacion-de-tributos-intereses-de-mora-y-multas-por-ob:art-2:002", "art-2", .umbral, "general", .centavosUsd, none, (some ⟨.le, 10000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-condonacion-de-tributos-intereses-de-mora-y-multas-por-ob:art-4:001", "art-4", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-condonacion-de-tributos-intereses-de-mora-y-multas-por-ob:art-4:002", "art-4", .plazo, "general", .diasHabiles, none, (some ⟨.le, 60, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-condonacion-de-tributos-intereses-de-mora-y-multas-por-ob:art-4:003", "art-4", .tasa, "general", .puntosBase, none, (some ⟨.le, 7500, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-condonacion-de-tributos-intereses-de-mora-y-multas-por-ob:art-4:004", "art-4", .tasa, "general", .puntosBase, none, (some ⟨.le, 5000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-condonacion-de-tributos-intereses-de-mora-y-multas-por-ob:art-4:005", "art-4", .tasa, "general", .puntosBase, none, (some ⟨.le, 2500, 1⟩), false, false, "hasta"⟩
    ]
  }

def modelo_ley_de_condonacion_del_pago_de_los_intereses_normales_y_de_mora_d : ModeloNorma :=
  { slug := "ley-de-condonacion-del-pago-de-los-intereses-normales-y-de-mora-d"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 2
    totalUnidadesVigentes := 2
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2"]
    articulosEstructurales := []
    reglas := []
  }

def modelo_ley_de_control_tributario_y_financiero : ModeloNorma :=
  { slug := "ley-de-control-tributario-y-financiero"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 92
    totalUnidadesVigentes := 92
    articulosEjecutables := ["art-2", "art-7", "art-22", "art-23", "art-25", "art-26", "art-32", "art-34", "art-38", "art-42", "art-45", "art-49", "art-51", "art-56", "art-67", "art-71", "art-76", "art-77", "art-79", "art-83", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-quinta"]
    articulosL4 := ["art-1", "art-3", "art-4", "art-5", "art-6", "art-8", "art-9", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-20", "art-21", "art-27", "art-28", "art-30", "art-31", "art-33", "art-35", "art-37", "art-39", "art-40", "art-41", "art-43", "art-44", "art-47", "art-50", "art-53", "art-54", "art-55", "art-58", "art-59", "art-62", "art-63", "art-64", "art-65", "art-66", "art-69", "art-70", "art-78", "art-82", "art-84"]
    articulosEstructurales := ["art-19", "art-24", "art-29", "art-36", "art-46", "art-48", "art-52", "art-57", "art-60", "art-61", "art-68", "art-72", "art-73", "art-74", "art-75", "art-80", "art-81", "disposicion-transitoria-cuarta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-control-tributario-y-financiero:art-2:001", "art-2", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-control-tributario-y-financiero:art-7:001", "art-7", .obligacion, "institucion_financiera", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-control-tributario-y-financiero:art-22:001", "art-22", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-control-tributario-y-financiero:art-23:001", "art-23", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-control-tributario-y-financiero:art-25:001", "art-25", .obligacion, "trabajador", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-control-tributario-y-financiero:art-26:001", "art-26", .prohibicion, "institucion_financiera", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-control-tributario-y-financiero:art-32:001", "art-32", .tasa, "general", .porMil, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-control-tributario-y-financiero:art-32:002", "art-32", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-control-tributario-y-financiero:art-34:001", "art-34", .tasa, "general", .porMil, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-control-tributario-y-financiero:art-34:002", "art-34", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-control-tributario-y-financiero:art-38:001", "art-38", .prohibicion, "contribuyente", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-control-tributario-y-financiero:art-42:001", "art-42", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-control-tributario-y-financiero:art-45:001", "art-45", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-control-tributario-y-financiero:art-49:001", "art-49", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-control-tributario-y-financiero:art-51:001", "art-51", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-control-tributario-y-financiero:art-56:001", "art-56", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-control-tributario-y-financiero:art-67:001", "art-67", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-control-tributario-y-financiero:art-71:001", "art-71", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-control-tributario-y-financiero:art-76:001", "art-76", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-control-tributario-y-financiero:art-77:001", "art-77", .plazo, "general", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-control-tributario-y-financiero:art-77:002", "art-77", .umbral, "general", .otra, none, (some ⟨.le, 5000, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-de-control-tributario-y-financiero:art-79:001", "art-79", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-control-tributario-y-financiero:art-83:001", "art-83", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-control-tributario-y-financiero:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-control-tributario-y-financiero:disposicion-transitoria-primera:002", "disposicion-transitoria-primera", .tasa, "administracion", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-control-tributario-y-financiero:disposicion-transitoria-primera:003", "disposicion-transitoria-primera", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-control-tributario-y-financiero:disposicion-transitoria-primera:004", "disposicion-transitoria-primera", .tasa, "general", .puntosBase, (some ⟨.eq, 8000, 1⟩), (some ⟨.eq, 8000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-control-tributario-y-financiero:disposicion-transitoria-primera:005", "disposicion-transitoria-primera", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-control-tributario-y-financiero:disposicion-transitoria-primera:006", "disposicion-transitoria-primera", .tasa, "general", .puntosBase, (some ⟨.eq, 6000, 1⟩), (some ⟨.eq, 6000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-control-tributario-y-financiero:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .diasHabiles, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-control-tributario-y-financiero:disposicion-transitoria-segunda:002", "disposicion-transitoria-segunda", .plazo, "general", .diasHabiles, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-control-tributario-y-financiero:disposicion-transitoria-segunda:003", "disposicion-transitoria-segunda", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-control-tributario-y-financiero:disposicion-transitoria-segunda:004", "disposicion-transitoria-segunda", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-control-tributario-y-financiero:disposicion-transitoria-segunda:005", "disposicion-transitoria-segunda", .tasa, "general", .puntosBase, (some ⟨.eq, 8000, 1⟩), (some ⟨.eq, 8000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-control-tributario-y-financiero:disposicion-transitoria-segunda:006", "disposicion-transitoria-segunda", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-control-tributario-y-financiero:disposicion-transitoria-segunda:007", "disposicion-transitoria-segunda", .tasa, "general", .puntosBase, (some ⟨.eq, 6000, 1⟩), (some ⟨.eq, 6000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-control-tributario-y-financiero:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .diasHabiles, none, (some ⟨.le, 90, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-control-tributario-y-financiero:disposicion-transitoria-tercera:002", "disposicion-transitoria-tercera", .tasa, "general", .puntosBase, (some ⟨.eq, 2500, 1⟩), (some ⟨.eq, 2500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-control-tributario-y-financiero:disposicion-transitoria-tercera:003", "disposicion-transitoria-tercera", .tasa, "general", .puntosBase, (some ⟨.eq, 7500, 1⟩), (some ⟨.eq, 7500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-control-tributario-y-financiero:disposicion-transitoria-tercera:004", "disposicion-transitoria-tercera", .plazo, "general", .diasHabiles, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-control-tributario-y-financiero:disposicion-transitoria-tercera:005", "disposicion-transitoria-tercera", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-control-tributario-y-financiero:disposicion-transitoria-tercera:006", "disposicion-transitoria-tercera", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-control-tributario-y-financiero:disposicion-transitoria-tercera:007", "disposicion-transitoria-tercera", .tasa, "general", .puntosBase, (some ⟨.eq, 8000, 1⟩), (some ⟨.eq, 8000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-control-tributario-y-financiero:disposicion-transitoria-tercera:008", "disposicion-transitoria-tercera", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-control-tributario-y-financiero:disposicion-transitoria-tercera:009", "disposicion-transitoria-tercera", .tasa, "general", .puntosBase, (some ⟨.eq, 6000, 1⟩), (some ⟨.eq, 6000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-control-tributario-y-financiero:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "general", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, true, "exacto"⟩
    ]
  }

def modelo_ley_de_creacion_de_fondos_de_desarrollo_gremial_agropecuario : ModeloNorma :=
  { slug := "ley-de-creacion-de-fondos-de-desarrollo-gremial-agropecuario"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 11
    totalUnidadesVigentes := 11
    articulosEjecutables := ["art-2", "art-3", "art-5", "art-9"]
    articulosL4 := ["art-1", "art-4", "art-6", "art-7", "art-8", "art-10"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-creacion-de-fondos-de-desarrollo-gremial-agropecuario:art-2:001", "art-2", .tasa, "beneficiario", .puntosBase, (some ⟨.ge, 50, 1⟩), none, false, false, "no menor"⟩,
      ⟨"ley-de-creacion-de-fondos-de-desarrollo-gremial-agropecuario:art-2:002", "art-2", .tasa, "beneficiario", .puntosBase, none, (some ⟨.le, 500, 1⟩), false, false, "no mayor"⟩,
      ⟨"ley-de-creacion-de-fondos-de-desarrollo-gremial-agropecuario:art-3:001", "art-3", .tasa, "general", .puntosBase, (some ⟨.ge, 20000, 3⟩), none, false, true, "al menos"⟩,
      ⟨"ley-de-creacion-de-fondos-de-desarrollo-gremial-agropecuario:art-5:001", "art-5", .sancion, "juez", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-creacion-de-fondos-de-desarrollo-gremial-agropecuario:art-9:001", "art-9", .tasa, "administracion", .puntosBase, (some ⟨.ge, 500, 1⟩), none, false, true, "no menor"⟩
    ]
  }

def modelo_ley_de_creacion_de_fondos_para_el_desarrollo_de_la_infancia : ModeloNorma :=
  { slug := "ley-de-creacion-de-fondos-para-el-desarrollo-de-la-infancia"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 10
    totalUnidadesVigentes := 9
    articulosEjecutables := ["art-2"]
    articulosL4 := ["art-1", "art-3", "art-4", "art-5", "art-6", "art-7", "art-9"]
    articulosEstructurales := ["art-10"]
    reglas := [
      ⟨"ley-de-creacion-de-fondos-para-el-desarrollo-de-la-infancia:art-2:001", "art-2", .tasa, "general", .puntosBase, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-creacion-de-fondos-para-el-desarrollo-de-la-infancia:art-2:002", "art-2", .plazo, "general", .meses, (some ⟨.ge, 6, 1⟩), none, false, false, "cumplido"⟩
    ]
  }

def modelo_ley_de_creacion_del_fondo_nacional_de_modernizacion_y_ampliacion : ModeloNorma :=
  { slug := "ley-de-creacion-del-fondo-nacional-de-modernizacion-y-ampliacion"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := ["art-1", "art-3", "art-4", "art-5", "art-6"]
    articulosL4 := ["art-2"]
    articulosEstructurales := []
    reglas := [
      ⟨"ley-de-creacion-del-fondo-nacional-de-modernizacion-y-ampliacion:art-1:001", "art-1", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-de-creacion-del-fondo-nacional-de-modernizacion-y-ampliacion:art-3:001", "art-3", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-creacion-del-fondo-nacional-de-modernizacion-y-ampliacion:art-4:001", "art-4", .tasa, "institucion_financiera", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-de-creacion-del-fondo-nacional-de-modernizacion-y-ampliacion:art-5:001", "art-5", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-creacion-del-fondo-nacional-de-modernizacion-y-ampliacion:art-6:001", "art-6", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, true, "exacto"⟩
    ]
  }

def modelo_ley_de_creacion_del_fondo_nacional_para_la_nutricion_y_proteccion : ModeloNorma :=
  { slug := "ley-de-creacion-del-fondo-nacional-para-la-nutricion-y-proteccion"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := ["art-4"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-5"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-creacion-del-fondo-nacional-para-la-nutricion-y-proteccion:art-4:001", "art-4", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "no mayor de"⟩
    ]
  }

def modelo_ley_de_creacion_del_impuesto_para_la_vivienda_rural_de_interes_so : ModeloNorma :=
  { slug := "ley-de-creacion-del-impuesto-para-la-vivienda-rural-de-interes-so"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 5
    totalUnidadesVigentes := 5
    articulosEjecutables := ["art-1", "art-2", "art-3"]
    articulosL4 := ["art-4"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-creacion-del-impuesto-para-la-vivienda-rural-de-interes-so:art-1:001", "art-1", .umbral, "general", .sbu, none, (some ⟨.le, 20000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-creacion-del-impuesto-para-la-vivienda-rural-de-interes-so:art-1:002", "art-1", .umbral, "general", .sbu, (some ⟨.ge, 20100, 1⟩), (some ⟨.le, 50000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-creacion-del-impuesto-para-la-vivienda-rural-de-interes-so:art-1:003", "art-1", .tasa, "general", .porMil, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-creacion-del-impuesto-para-la-vivienda-rural-de-interes-so:art-1:004", "art-1", .umbral, "general", .sbu, (some ⟨.ge, 50100, 1⟩), (some ⟨.le, 100000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-creacion-del-impuesto-para-la-vivienda-rural-de-interes-so:art-1:005", "art-1", .tasa, "general", .porMil, (some ⟨.eq, 20, 1⟩), (some ⟨.eq, 20, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-creacion-del-impuesto-para-la-vivienda-rural-de-interes-so:art-1:006", "art-1", .umbral, "general", .sbu, (some ⟨.ge, 100100, 1⟩), none, false, false, "en adelante"⟩,
      ⟨"ley-de-creacion-del-impuesto-para-la-vivienda-rural-de-interes-so:art-1:007", "art-1", .tasa, "general", .porMil, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-creacion-del-impuesto-para-la-vivienda-rural-de-interes-so:art-2:001", "art-2", .plazo, "administracion", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-creacion-del-impuesto-para-la-vivienda-rural-de-interes-so:art-2:002", "art-2", .sancion, "general", .otra, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-creacion-del-impuesto-para-la-vivienda-rural-de-interes-so:art-3:001", "art-3", .umbral, "administracion", .centavosUsd, none, (some ⟨.le, 50000, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-de-creacion-del-impuesto-para-la-vivienda-rural-de-interes-so:art-3:002", "art-3", .umbral, "administracion", .centavosUsd, none, (some ⟨.le, 150000, 1⟩), false, false, "no exceda"⟩
    ]
  }

def modelo_ley_de_creacion_del_servicio_de_rentas_internas : ModeloNorma :=
  { slug := "ley-de-creacion-del-servicio-de-rentas-internas"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 31
    totalUnidadesVigentes := 28
    articulosEjecutables := ["art-5", "art-8", "art-11", "art-12", "art-15", "art-21-innum-1", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-reformatoria-ley-99-41-transitoria-cuarta"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-6", "art-9", "art-10", "art-13", "art-14", "art-16", "art-17", "art-18", "art-20"]
    articulosEstructurales := ["art-21", "art-22", "disposicion-transitoria-primera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-creacion-del-servicio-de-rentas-internas:art-5:001", "art-5", .plazo, "general", .dias, none, (some ⟨.le, 15, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-de-creacion-del-servicio-de-rentas-internas:art-8:001", "art-8", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-creacion-del-servicio-de-rentas-internas:art-11:001", "art-11", .prohibicion, "administracion", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-creacion-del-servicio-de-rentas-internas:art-12:001", "art-12", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-de-creacion-del-servicio-de-rentas-internas:art-15:001", "art-15", .plazo, "juez", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-de-creacion-del-servicio-de-rentas-internas:art-21-innum-1:001", "art-21-innum-1", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-creacion-del-servicio-de-rentas-internas:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .umbral, "administracion", .otra, (some ⟨.eq, 10000000, 1⟩), (some ⟨.eq, 10000000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-creacion-del-servicio-de-rentas-internas:disposicion-transitoria-segunda:002", "disposicion-transitoria-segunda", .umbral, "administracion", .otra, none, (some ⟨.le, 160000000, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-de-creacion-del-servicio-de-rentas-internas:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "administracion", .dias, none, (some ⟨.le, 15, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-de-creacion-del-servicio-de-rentas-internas:disposicion-reformatoria-ley-99-41-transitoria-cuarta:001", "disposicion-reformatoria-ley-99-41-transitoria-cuarta", .plazo, "administracion", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, true, "exacto"⟩
    ]
  }

def modelo_ley_de_derechos_consulares : ModeloNorma :=
  { slug := "ley-de-derechos-consulares"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 14
    totalUnidadesVigentes := 14
    articulosEjecutables := ["art-6", "art-9", "art-10"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-7", "art-8", "art-11", "art-12"]
    articulosEstructurales := ["disposicion-derogatoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-derechos-consulares:art-6:001", "art-6", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 8, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-de-derechos-consulares:art-9:001", "art-9", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-derechos-consulares:art-10:001", "art-10", .plazo, "general", .diasHabiles, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, true, "exacto"⟩
    ]
  }

def modelo_ley_de_fortalecimiento_y_sostenibilidad_crediticia : ModeloNorma :=
  { slug := "ley-de-fortalecimiento-y-sostenibilidad-crediticia"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 9
    totalUnidadesVigentes := 9
    articulosEjecutables := ["disposicion-transitoria-segunda"]
    articulosL4 := ["art-1", "art-2", "art-3"]
    articulosEstructurales := ["disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-transitoria-primera", "disposicion-derogatoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-fortalecimiento-y-sostenibilidad-crediticia:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-de-fortalecimiento-y-sostenibilidad-crediticia:disposicion-transitoria-segunda:002", "disposicion-transitoria-segunda", .plazo, "administracion", .meses, none, (some ⟨.le, 4, 1⟩), false, false, "no mayor de"⟩
    ]
  }

def modelo_ley_de_incentivos_tributarios_por_la_conservacion_de_las_areas_hi : ModeloNorma :=
  { slug := "ley-de-incentivos-tributarios-por-la-conservacion-de-las-areas-hi"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 5
    totalUnidadesVigentes := 5
    articulosEjecutables := ["art-1", "art-2", "art-3"]
    articulosL4 := ["art-4"]
    articulosEstructurales := ["art-5"]
    reglas := [
      ⟨"ley-de-incentivos-tributarios-por-la-conservacion-de-las-areas-hi:art-1:001", "art-1", .tasa, "administracion", .puntosBase, none, (some ⟨.le, 2000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-incentivos-tributarios-por-la-conservacion-de-las-areas-hi:art-1:002", "art-1", .plazo, "administracion", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-incentivos-tributarios-por-la-conservacion-de-las-areas-hi:art-2:001", "art-2", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-incentivos-tributarios-por-la-conservacion-de-las-areas-hi:art-2:002", "art-2", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-incentivos-tributarios-por-la-conservacion-de-las-areas-hi:art-3:001", "art-3", .plazo, "general", .anios, none, (some ⟨.le, 2, 1⟩), false, true, "dentro de"⟩
    ]
  }

def modelo_ley_de_incremento_de_rentas_para_la_junta_de_recursos_hidraulicos : ModeloNorma :=
  { slug := "ley-de-incremento-de-rentas-para-la-junta-de-recursos-hidraulicos"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 2
    totalUnidadesVigentes := 2
    articulosEjecutables := ["art-unico"]
    articulosL4 := []
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-incremento-de-rentas-para-la-junta-de-recursos-hidraulicos:art-unico:001", "art-unico", .tasa, "general", .puntosBase, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-incremento-de-rentas-para-la-junta-de-recursos-hidraulicos:art-unico:002", "art-unico", .tasa, "general", .puntosBase, (some ⟨.eq, 300, 1⟩), (some ⟨.eq, 300, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_reforma_tributaria : ModeloNorma :=
  { slug := "ley-de-reforma-tributaria"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 28
    totalUnidadesVigentes := 25
    articulosEjecutables := ["art-6", "art-7", "art-9", "art-10", "art-11", "art-13", "art-13-1", "art-13-2", "disposicion-general-primera", "disposicion-general-tercera", "disposicion-transitoria-tercera"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-5", "art-8", "art-12", "art-13-3", "art-60", "art-62"]
    articulosEstructurales := ["art-61", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-final-unica", "disposicion-reformatoria-ley-2006-66-art-2"]
    reglas := [
      ⟨"ley-de-reforma-tributaria:art-6:001", "art-6", .plazo, "general", .meses, none, (some ⟨.le, 3, 1⟩), false, true, "no mayor"⟩,
      ⟨"ley-de-reforma-tributaria:art-7:001", "art-7", .tasa, "general", .puntosBase, (some ⟨.eq, 8000, 1⟩), (some ⟨.eq, 8000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-reforma-tributaria:art-7:002", "art-7", .tasa, "trabajador", .puntosBase, (some ⟨.eq, 8000, 1⟩), (some ⟨.eq, 8000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-reforma-tributaria:art-9:001", "art-9", .tasa, "general", .puntosBase, (some ⟨.eq, 7000, 1⟩), (some ⟨.eq, 7000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-reforma-tributaria:art-9:002", "art-9", .umbral, "general", .fraccionBasica, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-reforma-tributaria:art-9:003", "art-9", .umbral, "general", .fraccionBasica, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-reforma-tributaria:art-10:001", "art-10", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-reforma-tributaria:art-11:001", "art-11", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-reforma-tributaria:art-13:001", "art-13", .plazo, "general", .horas, none, (some ⟨.le, 24, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-de-reforma-tributaria:art-13-1:001", "art-13-1", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-reforma-tributaria:art-13-2:001", "art-13-2", .plazo, "administracion", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-reforma-tributaria:art-13-2:002", "art-13-2", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-reforma-tributaria:disposicion-general-primera:001", "disposicion-general-primera", .umbral, "general", .centavosUsd, none, (some ⟨.lt, 2000, 1⟩), false, true, "inferior"⟩,
      ⟨"ley-de-reforma-tributaria:disposicion-general-tercera:001", "disposicion-general-tercera", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-reforma-tributaria:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, true, "exacto"⟩
    ]
  }

def modelo_ley_de_regimen_tributario_interno : ModeloNorma :=
  { slug := "ley-de-regimen-tributario-interno"
    area := .a1TributarioFinanciero
    totalUnidadesCorpus := 252
    totalUnidadesVigentes := 210
    articulosEjecutables := ["art-4-innum-1", "art-4-1", "art-4-1-innum-1", "art-8", "art-9", "art-9-innum-1", "art-9-innum-2", "art-9-innum-3", "art-10", "art-10-innum-2", "art-10-innum-3", "art-10-innum-4", "art-11", "art-12", "art-13", "art-15-innum-4", "art-19", "art-22-innum-1", "art-23", "art-24", "art-27", "art-27-1", "art-28", "art-29", "art-31", "art-32", "art-33", "art-35", "art-35-7", "art-35-8", "art-35-9", "art-37", "art-37-innum-1", "art-37-innum-2", "art-37-1", "art-37-2", "art-37-3", "art-37-3-innum-2", "art-39", "art-39-2", "art-39-2-1", "art-39-3", "art-40a-innum-1", "art-41", "art-42", "art-42-1", "art-45", "art-47", "art-50", "art-51", "art-51-1", "art-51-6", "art-51-7", "art-55", "art-55-innum-1", "art-56", "art-62", "art-63", "art-63-innum-2", "art-64", "art-65", "art-65-innum-1", "art-66", "art-66-innum-1", "art-67", "art-69", "art-70", "art-72", "art-72-innum-1", "art-72-innum-2", "art-74", "art-74-innum-1", "art-74-innum-2", "art-76", "art-77", "art-80", "art-81", "art-82", "art-83", "art-85", "art-89", "art-97-innum-1", "art-97-3", "art-97-4", "art-97-5", "art-97-6", "art-97-7", "art-97-9", "art-98-innum-1", "art-98-innum-2", "art-100", "art-101", "art-103", "art-103-innum-1", "art-105", "art-105-innum-1", "art-106", "art-107-a", "art-107-c", "art-107-d", "art-110", "art-111", "art-117", "art-119", "disposicion-general-unica", "disposicion-transitoria-primera", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-novena", "disposicion-transitoria-cuarta-2", "disposicion-transitoria-segunda-2", "disposicion-transitoria-quinta-2"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-4-2", "art-4-3", "art-4-3-innum-1", "art-5", "art-6", "art-7", "art-10-innum-1", "art-14", "art-15", "art-15-innum-1", "art-15-innum-3", "art-16", "art-17", "art-18", "art-20", "art-21", "art-22", "art-25", "art-26", "art-26-innum-1", "art-30", "art-34", "art-35-1", "art-35-2", "art-35-3", "art-35-4", "art-35-5", "art-36-innum-1", "art-40", "art-40a", "art-43", "art-44", "art-46", "art-48", "art-48-innum-1", "art-49", "art-51-2", "art-51-3", "art-51-4", "art-51-5", "art-52", "art-53", "art-54", "art-57", "art-58", "art-59", "art-60", "art-61", "art-63-innum-1", "art-66-innum-2", "art-66-innum-3", "art-68", "art-72-innum-6", "art-73", "art-74-innum-3", "art-75", "art-75-innum-1", "art-78", "art-79", "art-82-innum-1", "art-84", "art-86", "art-87", "art-88", "art-89-innum-1", "art-90", "art-96", "art-97", "art-97-1", "art-97-8", "art-97-10", "art-98", "art-99", "art-104", "art-107", "art-107-b", "art-108", "art-112", "art-113", "art-114", "art-115", "art-116", "art-120", "art-120-innum-1", "art-121", "art-122"]
    articulosEstructurales := ["art-15-innum-2", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-decima", "disposicion-transitoria-tercera-2"]
    reglas := [
      ⟨"ley-de-regimen-tributario-interno:art-4-innum-1:001", "art-4-innum-1", .tasa, "general", .puntosBase, none, (some ⟨.lt, 6000, 1⟩), false, true, "inferior"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-4-1:001", "art-4-1", .plazo, "juez", .diasHabiles, (some ⟨.ge, 183, 1⟩), none, false, false, "o más"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-4-1:002", "art-4-1", .plazo, "juez", .diasHabiles, (some ⟨.ge, 183, 1⟩), none, false, false, "o más"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-4-1:003", "art-4-1", .plazo, "juez", .meses, (some ⟨.eq, 12, 1⟩), (some ⟨.eq, 12, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-4-1:004", "art-4-1", .plazo, "juez", .diasHabiles, (some ⟨.ge, 183, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-4-1:005", "art-4-1", .plazo, "juez", .diasHabiles, (some ⟨.ge, 183, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-4-1:006", "art-4-1", .plazo, "persona_natural", .meses, none, (some ⟨.le, 12, 1⟩), false, false, "durante los últimos"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-4-1:007", "art-4-1", .umbral, "juez", .centavosUsd, (some ⟨.gt, 100000000, 1⟩), none, false, false, "mayor"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-4-1:008", "art-4-1", .plazo, "general", .diasHabiles, none, (some ⟨.le, 183, 1⟩), false, false, "no más de"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-4-1-innum-1:001", "art-4-1-innum-1", .plazo, "juez", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-4-1-innum-1:002", "art-4-1-innum-1", .umbral, "persona_natural", .centavosUsd, (some ⟨.ge, 15000000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-4-1-innum-1:003", "art-4-1-innum-1", .umbral, "persona_natural", .centavosUsd, (some ⟨.ge, 251000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-4-1-innum-1:004", "art-4-1-innum-1", .plazo, "persona_natural", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-8:001", "art-8", .plazo, "general", .meses, none, (some ⟨.lt, 6, 1⟩), false, true, "inferior"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-9:001", "art-9", .tasa, "persona_juridica", .puntosBase, (some ⟨.ge, 4900, 1⟩), none, false, false, "o más"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-9:002", "art-9", .umbral, "general", .anios, (some ⟨.gt, 65, 1⟩), none, false, false, "mayor"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-9:003", "art-9", .umbral, "general", .fraccionBasica, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-9:004", "art-9", .plazo, "general", .diasHabiles, (some ⟨.ge, 180, 1⟩), none, false, false, "o más"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-9:005", "art-9", .plazo, "general", .diasHabiles, (some ⟨.ge, 180, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-9:006", "art-9", .plazo, "general", .diasHabiles, (some ⟨.ge, 180, 1⟩), none, false, false, "o más"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-9:007", "art-9", .plazo, "administracion", .diasHabiles, (some ⟨.ge, 360, 1⟩), none, false, false, "o más"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-9:008", "art-9", .umbral, "persona_juridica", .fraccionBasica, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-9:009", "art-9", .tasa, "persona_juridica", .puntosBase, none, (some ⟨.lt, 2500, 1⟩), false, false, "inferior"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-9:010", "art-9", .tasa, "persona_juridica", .puntosBase, (some ⟨.gt, 2500, 1⟩), none, false, false, "exceder"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-9:011", "art-9", .tasa, "persona_juridica", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-9-innum-1:001", "art-9-innum-1", .tasa, "general", .puntosBase, (some ⟨.eq, 0, 1⟩), (some ⟨.eq, 0, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-9-innum-1:002", "art-9-innum-1", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-9-innum-1:003", "art-9-innum-1", .tasa, "persona_juridica", .puntosBase, (some ⟨.eq, 1500, 1⟩), (some ⟨.eq, 1500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-9-innum-2:001", "art-9-innum-2", .plazo, "general", .anios, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-9-innum-3:001", "art-9-innum-3", .plazo, "general", .anios, (some ⟨.eq, 7, 1⟩), (some ⟨.eq, 7, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-9-innum-3:002", "art-9-innum-3", .umbral, "general", .centavosUsd, (some ⟨.ge, 10000000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-9-innum-3:003", "art-9-innum-3", .tasa, "general", .puntosBase, (some ⟨.ge, 1000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:001", "art-10", .tasa, "general", .puntosBase, none, (some ⟨.le, 30000, 1⟩), false, false, "no mayor"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:002", "art-10", .tasa, "juez", .puntosBase, none, (some ⟨.le, 2000, 1⟩), false, false, "no mayor"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:003", "art-10", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:004", "art-10", .tasa, "general", .puntosBase, none, (some ⟨.le, 300, 1⟩), false, false, "no exceder"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:005", "art-10", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:006", "art-10", .tasa, "general", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:007", "art-10", .tasa, "general", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:008", "art-10", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:009", "art-10", .tasa, "general", .puntosBase, none, (some ⟨.le, 500, 1⟩), false, false, "no exceder"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:010", "art-10", .tasa, "trabajador", .puntosBase, (some ⟨.eq, 15000, 1⟩), (some ⟨.eq, 15000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:011", "art-10", .plazo, "empleador", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:012", "art-10", .tasa, "trabajador", .puntosBase, none, (some ⟨.le, 14000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:013", "art-10", .plazo, "general", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:014", "art-10", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:015", "art-10", .plazo, "general", .meses, (some ⟨.eq, 7, 1⟩), (some ⟨.eq, 7, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:016", "art-10", .tasa, "general", .puntosBase, (some ⟨.eq, 12000, 1⟩), (some ⟨.eq, 12000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:017", "art-10", .plazo, "general", .meses, (some ⟨.eq, 8, 1⟩), (some ⟨.eq, 8, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:018", "art-10", .tasa, "general", .puntosBase, (some ⟨.eq, 13000, 1⟩), (some ⟨.eq, 13000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:019", "art-10", .plazo, "general", .meses, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:020", "art-10", .tasa, "general", .puntosBase, (some ⟨.eq, 14000, 1⟩), (some ⟨.eq, 14000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:021", "art-10", .tasa, "general", .puntosBase, (some ⟨.ge, 1000, 1⟩), (some ⟨.le, 2500, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:022", "art-10", .plazo, "general", .meses, (some ⟨.eq, 12, 1⟩), (some ⟨.eq, 12, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:023", "art-10", .tasa, "general", .puntosBase, (some ⟨.ge, 2501, 1⟩), (some ⟨.le, 5000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:024", "art-10", .plazo, "general", .meses, (some ⟨.eq, 24, 1⟩), (some ⟨.eq, 24, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:025", "art-10", .tasa, "general", .puntosBase, (some ⟨.gt, 5000, 1⟩), none, false, false, "exceder"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:026", "art-10", .plazo, "general", .meses, (some ⟨.eq, 36, 1⟩), (some ⟨.eq, 36, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:027", "art-10", .umbral, "contribuyente", .anios, (some ⟨.ge, 18, 1⟩), (some ⟨.le, 29, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:028", "art-10", .tasa, "contribuyente", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:029", "art-10", .tasa, "general", .puntosBase, (some ⟨.eq, 7500, 1⟩), (some ⟨.eq, 7500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:030", "art-10", .umbral, "general", .anios, (some ⟨.ge, 18, 1⟩), (some ⟨.le, 29, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:031", "art-10", .tasa, "contribuyente", .puntosBase, (some ⟨.eq, 7500, 1⟩), (some ⟨.eq, 7500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:032", "art-10", .sancion, "contribuyente", .anios, (some ⟨.gt, 1, 1⟩), none, false, false, "superior"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:033", "art-10", .tasa, "contribuyente", .puntosBase, (some ⟨.eq, 7500, 1⟩), (some ⟨.eq, 7500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:034", "art-10", .tasa, "administracion", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:035", "art-10", .tasa, "general", .puntosBase, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:036", "art-10", .tasa, "general", .puntosBase, none, (some ⟨.le, 1000, 1⟩), false, false, "no exceder"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:037", "art-10", .tasa, "empleador", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:038", "art-10", .umbral, "general", .centavosUsd, (some ⟨.gt, 3500000, 1⟩), none, false, false, "exceder"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:039", "art-10", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:040", "art-10", .tasa, "general", .puntosBase, (some ⟨.eq, 15000, 1⟩), (some ⟨.eq, 15000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:041", "art-10", .plazo, "general", .anios, (some ⟨.ge, 10, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:042", "art-10", .plazo, "general", .diasHabiles, none, (some ⟨.le, 90, 1⟩), false, false, "no exceder"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:043", "art-10", .sancion, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:044", "art-10", .tasa, "general", .puntosBase, none, (some ⟨.le, 15000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:045", "art-10", .tasa, "general", .puntosBase, none, (some ⟨.le, 15000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:046", "art-10", .tasa, "general", .puntosBase, none, (some ⟨.le, 1000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:047", "art-10", .tasa, "general", .puntosBase, none, (some ⟨.le, 100, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:048", "art-10", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10:049", "art-10", .tasa, "contribuyente", .puntosBase, none, (some ⟨.le, 1000, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10-innum-2:001", "art-10-innum-2", .tasa, "juez", .puntosBase, none, (some ⟨.le, 1800, 1⟩), false, false, "rótulo máximo"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10-innum-2:002", "art-10-innum-2", .tasa, "juez", .puntosBase, none, (some ⟨.le, 1800, 1⟩), false, false, "rótulo máximo"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10-innum-2:003", "art-10-innum-2", .tasa, "juez", .puntosBase, (some ⟨.eq, 1800, 1⟩), (some ⟨.eq, 1800, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10-innum-2:004", "art-10-innum-2", .umbral, "contribuyente", .anios, none, (some ⟨.le, 21, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10-innum-3:001", "art-10-innum-3", .tasa, "juez", .puntosBase, (some ⟨.eq, 3000, 1⟩), (some ⟨.eq, 3000, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10-innum-4:001", "art-10-innum-4", .tasa, "juez", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10-innum-4:002", "art-10-innum-4", .tasa, "juez", .puntosBase, none, (some ⟨.le, 3000, 1⟩), false, false, "rótulo máximo"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-10-innum-4:003", "art-10-innum-4", .plazo, "administracion", .diasHabiles, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-11:001", "art-11", .tasa, "general", .puntosBase, none, (some ⟨.le, 2500, 1⟩), false, true, "no exceder"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-12:001", "art-12", .plazo, "general", .anios, (some ⟨.eq, 20, 1⟩), (some ⟨.eq, 20, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-13:001", "art-13", .tasa, "general", .puntosBase, none, (some ⟨.le, 200, 1⟩), false, false, "no exceder"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-13:002", "art-13", .tasa, "general", .puntosBase, (some ⟨.eq, 7500, 1⟩), (some ⟨.eq, 7500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-13:003", "art-13", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-13:004", "art-13", .tasa, "juez", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-13:005", "art-13", .tasa, "juez", .puntosBase, (some ⟨.eq, 9000, 1⟩), (some ⟨.eq, 9000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-13:006", "art-13", .tasa, "general", .puntosBase, (some ⟨.eq, 9000, 1⟩), (some ⟨.eq, 9000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-15-innum-4:001", "art-15-innum-4", .plazo, "administracion", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-19:001", "art-19", .umbral, "trabajador", .centavosUsd, (some ⟨.gt, 30000000, 1⟩), none, false, true, "mayor"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-22-innum-1:001", "art-22-innum-1", .sancion, "administracion", .centavosUsd, none, (some ⟨.le, 1500000, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-23:001", "art-23", .plazo, "contribuyente", .diasHabiles, (some ⟨.ge, 30, 1⟩), none, false, true, "cumplido"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-24:001", "art-24", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-27:001", "art-27", .tasa, "administracion", .puntosBase, none, (some ⟨.le, 200, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-27:002", "art-27", .tasa, "juez", .puntosBase, (some ⟨.ge, 125, 1⟩), (some ⟨.le, 200, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-27:003", "art-27", .tasa, "general", .puntosBase, none, (some ⟨.le, 100, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-27:004", "art-27", .tasa, "administracion", .puntosBase, none, (some ⟨.le, 100, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-27:005", "art-27", .tasa, "contribuyente", .puntosBase, (some ⟨.eq, 300, 1⟩), (some ⟨.eq, 300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-27-1:001", "art-27-1", .tasa, "general", .puntosBase, (some ⟨.eq, 0, 1⟩), (some ⟨.eq, 0, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-27-1:002", "art-27-1", .tasa, "general", .puntosBase, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-27-1:003", "art-27-1", .tasa, "general", .puntosBase, (some ⟨.eq, 140, 1⟩), (some ⟨.eq, 140, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-27-1:004", "art-27-1", .tasa, "general", .puntosBase, (some ⟨.eq, 160, 1⟩), (some ⟨.eq, 160, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-27-1:005", "art-27-1", .tasa, "general", .puntosBase, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-27-1:006", "art-27-1", .tasa, "general", .puntosBase, (some ⟨.eq, 130, 1⟩), (some ⟨.eq, 130, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-27-1:007", "art-27-1", .tasa, "general", .puntosBase, (some ⟨.eq, 160, 1⟩), (some ⟨.eq, 160, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-27-1:008", "art-27-1", .tasa, "general", .puntosBase, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-27-1:009", "art-27-1", .tasa, "general", .puntosBase, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-28:001", "art-28", .tasa, "general", .puntosBase, (some ⟨.eq, 1500, 1⟩), (some ⟨.eq, 1500, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-29:001", "art-29", .tasa, "general", .puntosBase, (some ⟨.eq, 3000, 1⟩), (some ⟨.eq, 3000, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-31:001", "art-31", .tasa, "general", .puntosBase, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-32:001", "art-32", .tasa, "persona_juridica", .puntosBase, (some ⟨.eq, 2500, 1⟩), (some ⟨.eq, 2500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-32:002", "art-32", .tasa, "persona_juridica", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-32:003", "art-32", .tasa, "persona_juridica", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-33:001", "art-33", .tasa, "administracion", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-35:001", "art-35", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-35-7:001", "art-35-7", .tasa, "general", .puntosBase, (some ⟨.eq, 1500, 1⟩), (some ⟨.eq, 1500, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-35-8:001", "art-35-8", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-35-9:001", "art-35-9", .sancion, "trabajador", .sbu, none, (some ⟨.le, 3000, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-37:001", "art-37", .tasa, "general", .puntosBase, (some ⟨.eq, 2500, 1⟩), (some ⟨.eq, 2500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-37:002", "art-37", .tasa, "persona_juridica", .puntosBase, (some ⟨.eq, 300, 1⟩), (some ⟨.eq, 300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-37:003", "art-37", .tasa, "persona_juridica", .puntosBase, (some ⟨.eq, 300, 1⟩), (some ⟨.eq, 300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-37:004", "art-37", .tasa, "persona_juridica", .puntosBase, (some ⟨.ge, 5000, 1⟩), none, false, false, "igual o mayor"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-37:005", "art-37", .tasa, "general", .puntosBase, none, (some ⟨.lt, 5000, 1⟩), false, false, "inferior"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-37:006", "art-37", .tasa, "general", .puntosBase, (some ⟨.eq, 300, 1⟩), (some ⟨.eq, 300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-37:007", "art-37", .tasa, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-37-innum-1:001", "art-37-innum-1", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-37-innum-1:002", "art-37-innum-1", .tasa, "general", .puntosBase, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-37-innum-2:001", "art-37-innum-2", .tasa, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-37-1:001", "art-37-1", .tasa, "administracion", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-37-1:002", "art-37-1", .tasa, "administracion", .puntosBase, (some ⟨.eq, 800, 1⟩), (some ⟨.eq, 800, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-37-2:001", "art-37-2", .tasa, "juez", .puntosBase, (some ⟨.eq, 300, 1⟩), (some ⟨.eq, 300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-37-2:002", "art-37-2", .tasa, "juez", .puntosBase, (some ⟨.eq, 300, 1⟩), (some ⟨.eq, 300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-37-2:003", "art-37-2", .plazo, "juez", .anios, none, (some ⟨.le, 15, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-37-2:004", "art-37-2", .plazo, "general", .anios, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-37-3:001", "art-37-3", .tasa, "juez", .puntosBase, none, (some ⟨.le, 500, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-37-3-innum-2:001", "art-37-3-innum-2", .tasa, "general", .puntosBase, (some ⟨.eq, 300, 1⟩), (some ⟨.eq, 300, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-39:001", "art-39", .tasa, "juez", .puntosBase, (some ⟨.ge, 2000, 1⟩), none, false, false, "o más"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-39:002", "art-39", .plazo, "juez", .meses, (some ⟨.ge, 12, 1⟩), none, false, false, "antes del acto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-39:003", "art-39", .umbral, "juez", .fraccionBasica, (some ⟨.gt, 30000, 1⟩), none, false, false, "superior"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-39:004", "art-39", .umbral, "general", .fraccionBasica, (some ⟨.eq, 100000, 1⟩), (some ⟨.eq, 100000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-39:005", "art-39", .tasa, "general", .puntosBase, none, (some ⟨.le, 1000, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-39-2:001", "art-39-2", .tasa, "juez", .puntosBase, (some ⟨.eq, 1200, 1⟩), (some ⟨.eq, 1200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-39-2:002", "art-39-2", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-39-2:003", "art-39-2", .tasa, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-39-2:004", "art-39-2", .tasa, "juez", .puntosBase, (some ⟨.eq, 1200, 1⟩), (some ⟨.eq, 1200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-39-2:005", "art-39-2", .tasa, "beneficiario", .puntosBase, (some ⟨.eq, 1400, 1⟩), (some ⟨.eq, 1400, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-39-2:006", "art-39-2", .tasa, "persona_juridica", .puntosBase, (some ⟨.eq, 1400, 1⟩), (some ⟨.eq, 1400, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-39-2:007", "art-39-2", .umbral, "trabajador", .sbu, (some ⟨.eq, 300, 1⟩), (some ⟨.eq, 300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-39-2-1:001", "art-39-2-1", .umbral, "general", .centavosUsd, (some ⟨.eq, 10000000, 1⟩), (some ⟨.eq, 10000000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-39-2-1:002", "art-39-2-1", .tasa, "general", .puntosBase, (some ⟨.eq, 0, 1⟩), (some ⟨.eq, 0, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-39-2-1:003", "art-39-2-1", .umbral, "general", .centavosUsd, (some ⟨.ge, 10000001, 1⟩), none, false, false, "columna_desde"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-39-2-1:004", "art-39-2-1", .umbral, "general", .centavosUsd, none, (some ⟨.le, 100000000, 1⟩), false, false, "columna_hasta"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-39-2-1:005", "art-39-2-1", .tasa, "general", .puntosBase, (some ⟨.eq, 75, 1⟩), (some ⟨.eq, 75, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-39-2-1:006", "art-39-2-1", .umbral, "general", .centavosUsd, (some ⟨.ge, 100000001, 1⟩), none, false, false, "columna_desde"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-39-2-1:007", "art-39-2-1", .umbral, "general", .centavosUsd, none, (some ⟨.le, 1000000000, 1⟩), false, false, "columna_hasta"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-39-2-1:008", "art-39-2-1", .tasa, "general", .puntosBase, (some ⟨.eq, 125, 1⟩), (some ⟨.eq, 125, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-39-2-1:009", "art-39-2-1", .umbral, "general", .centavosUsd, (some ⟨.ge, 1000000001, 1⟩), none, false, false, "columna_desde"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-39-2-1:010", "art-39-2-1", .umbral, "general", .centavosUsd, none, (some ⟨.le, 10000000000, 1⟩), false, false, "columna_hasta"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-39-2-1:011", "art-39-2-1", .tasa, "general", .puntosBase, (some ⟨.eq, 175, 1⟩), (some ⟨.eq, 175, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-39-2-1:012", "art-39-2-1", .umbral, "general", .centavosUsd, (some ⟨.ge, 10000000001, 1⟩), none, false, false, "columna_desde"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-39-2-1:013", "art-39-2-1", .umbral, "general", .centavosUsd, none, (some ⟨.le, 50000000000, 1⟩), false, false, "columna_hasta"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-39-2-1:014", "art-39-2-1", .tasa, "general", .puntosBase, (some ⟨.eq, 225, 1⟩), (some ⟨.eq, 225, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-39-2-1:015", "art-39-2-1", .umbral, "general", .centavosUsd, (some ⟨.eq, 50000000001, 1⟩), (some ⟨.eq, 50000000001, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-39-2-1:016", "art-39-2-1", .tasa, "general", .puntosBase, (some ⟨.eq, 250, 1⟩), (some ⟨.eq, 250, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-39-2-1:017", "art-39-2-1", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-39-2-1:018", "art-39-2-1", .plazo, "general", .anios, none, (some ⟨.le, 3, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-39-3:001", "art-39-3", .tasa, "administracion", .puntosBase, (some ⟨.eq, 1500, 1⟩), (some ⟨.eq, 1500, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-40a-innum-1:001", "art-40a-innum-1", .sancion, "general", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-41:001", "art-41", .tasa, "juez", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-42:001", "art-42", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-42-1:001", "art-42-1", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-45:001", "art-45", .tasa, "administracion", .puntosBase, none, (some ⟨.le, 1000, 1⟩), false, false, "no superior"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-45:002", "art-45", .tasa, "general", .puntosBase, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-47:001", "art-47", .plazo, "contribuyente", .anios, none, (some ⟨.le, 3, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-47:002", "art-47", .tasa, "contribuyente", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-50:001", "art-50", .plazo, "general", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-50:002", "art-50", .sancion, "contribuyente", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-51:001", "art-51", .plazo, "general", .horas, none, (some ⟨.le, 24, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-51-1:001", "art-51-1", .tasa, "juez", .puntosBase, (some ⟨.ge, 2500, 1⟩), none, false, false, "igual o mayor"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-51-1:002", "art-51-1", .tasa, "general", .puntosBase, none, (some ⟨.lt, 6000, 1⟩), false, false, "inferior"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-51-6:001", "art-51-6", .prohibicion, "contribuyente", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-51-7:001", "art-51-7", .plazo, "contribuyente", .diasHabiles, (some ⟨.ge, 10, 1⟩), none, false, true, "no menor"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-55:001", "art-55", .tasa, "general", .puntosBase, (some ⟨.gt, 7000, 1⟩), none, false, false, "superior"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-55:002", "art-55", .tasa, "institucion_financiera", .puntosBase, none, (some ⟨.le, 500, 1⟩), false, false, "igual o menor"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-55-innum-1:001", "art-55-innum-1", .tasa, "general", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-56:001", "art-56", .umbral, "general", .centavosUsd, none, (some ⟨.le, 150000, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-56:002", "art-56", .umbral, "general", .centavosUsd, (some ⟨.gt, 150000, 1⟩), none, false, false, "superior"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-56:003", "art-56", .tasa, "general", .puntosBase, (some ⟨.eq, 1200, 1⟩), (some ⟨.eq, 1200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-56:004", "art-56", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-56:005", "art-56", .plazo, "persona_natural", .diasHabiles, none, (some ⟨.lt, 90, 1⟩), false, false, "menos de"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-56:006", "art-56", .tasa, "general", .puntosBase, (some ⟨.eq, 0, 1⟩), (some ⟨.eq, 0, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-56:007", "art-56", .tasa, "general", .puntosBase, (some ⟨.eq, 0, 1⟩), (some ⟨.eq, 0, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-62:001", "art-62", .plazo, "general", .horas, none, (some ⟨.le, 24, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-63:001", "art-63", .tasa, "contribuyente", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-63-innum-2:001", "art-63-innum-2", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-64:001", "art-64", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-65:001", "art-65", .tasa, "general", .puntosBase, (some ⟨.eq, 1300, 1⟩), (some ⟨.eq, 1300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-65:002", "art-65", .tasa, "general", .puntosBase, (some ⟨.ge, 1300, 1⟩), none, false, false, "no inferior"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-65:003", "art-65", .tasa, "general", .puntosBase, none, (some ⟨.le, 1500, 1⟩), false, false, "no mayor"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-65-innum-1:001", "art-65-innum-1", .tasa, "administracion", .puntosBase, (some ⟨.eq, 800, 1⟩), (some ⟨.eq, 800, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-66:001", "art-66", .plazo, "general", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-66:002", "art-66", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-66:003", "art-66", .tasa, "general", .puntosBase, (some ⟨.eq, 0, 1⟩), (some ⟨.eq, 0, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-66:004", "art-66", .tasa, "general", .puntosBase, (some ⟨.eq, 0, 1⟩), (some ⟨.eq, 0, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-66:005", "art-66", .tasa, "general", .puntosBase, (some ⟨.eq, 0, 1⟩), (some ⟨.eq, 0, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-66:006", "art-66", .tasa, "general", .puntosBase, (some ⟨.eq, 0, 1⟩), (some ⟨.eq, 0, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-66:007", "art-66", .tasa, "general", .puntosBase, (some ⟨.eq, 0, 1⟩), (some ⟨.eq, 0, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-66:008", "art-66", .tasa, "general", .puntosBase, (some ⟨.eq, 0, 1⟩), (some ⟨.eq, 0, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-66:009", "art-66", .tasa, "general", .puntosBase, (some ⟨.eq, 0, 1⟩), (some ⟨.eq, 0, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-66:010", "art-66", .tasa, "general", .puntosBase, (some ⟨.eq, 0, 1⟩), (some ⟨.eq, 0, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-66:011", "art-66", .tasa, "general", .puntosBase, (some ⟨.eq, 0, 1⟩), (some ⟨.eq, 0, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-66:012", "art-66", .tasa, "general", .puntosBase, (some ⟨.eq, 0, 1⟩), (some ⟨.eq, 0, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-66:013", "art-66", .tasa, "general", .puntosBase, (some ⟨.eq, 0, 1⟩), (some ⟨.eq, 0, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-66-innum-1:001", "art-66-innum-1", .tasa, "general", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-67:001", "art-67", .plazo, "general", .meses, (some ⟨.ge, 1, 1⟩), none, false, true, "o más"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-69:001", "art-69", .plazo, "contribuyente", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-69:002", "art-69", .plazo, "contribuyente", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-70:001", "art-70", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-72:001", "art-72", .plazo, "general", .diasHabiles, none, (some ⟨.le, 90, 1⟩), false, true, "no mayor de"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-72-innum-1:001", "art-72-innum-1", .plazo, "general", .diasHabiles, none, (some ⟨.le, 90, 1⟩), false, true, "no mayor de"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-72-innum-2:001", "art-72-innum-2", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-72-innum-2:002", "art-72-innum-2", .plazo, "general", .diasHabiles, none, (some ⟨.le, 90, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-74:001", "art-74", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 90, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-74:002", "art-74", .umbral, "trabajador", .sbu, none, (some ⟨.le, 200, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-74:003", "art-74", .sancion, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-74-innum-1:001", "art-74-innum-1", .umbral, "trabajador", .sbu, none, (some ⟨.le, 200, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-74-innum-1:002", "art-74-innum-1", .sancion, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-74-innum-2:001", "art-74-innum-2", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-76:001", "art-76", .tasa, "general", .puntosBase, (some ⟨.eq, 3000, 1⟩), (some ⟨.eq, 3000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-76:002", "art-76", .tasa, "general", .puntosBase, (some ⟨.eq, 3000, 1⟩), (some ⟨.eq, 3000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-76:003", "art-76", .tasa, "general", .puntosBase, (some ⟨.eq, 3000, 1⟩), (some ⟨.eq, 3000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-76:004", "art-76", .tasa, "administracion", .puntosBase, (some ⟨.eq, 3000, 1⟩), (some ⟨.eq, 3000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-76:005", "art-76", .tasa, "general", .puntosBase, (some ⟨.eq, 3000, 1⟩), (some ⟨.eq, 3000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-76:006", "art-76", .tasa, "general", .puntosBase, (some ⟨.eq, 3000, 1⟩), (some ⟨.eq, 3000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-76:007", "art-76", .tasa, "general", .puntosBase, (some ⟨.eq, 3000, 1⟩), (some ⟨.eq, 3000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-76:008", "art-76", .tasa, "general", .puntosBase, (some ⟨.eq, 3000, 1⟩), (some ⟨.eq, 3000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-76:009", "art-76", .umbral, "administracion", .centavosUsd, (some ⟨.gt, 433, 1⟩), none, false, false, "exceder"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-76:010", "art-76", .umbral, "persona_natural", .centavosUsd, (some ⟨.eq, 433, 1⟩), (some ⟨.eq, 433, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-76:011", "art-76", .tasa, "general", .puntosBase, (some ⟨.eq, 3000, 1⟩), (some ⟨.eq, 3000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-77:001", "art-77", .tasa, "general", .puntosBase, none, (some ⟨.lt, 7000, 1⟩), false, false, "menos de"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-77:002", "art-77", .plazo, "administracion", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-77:003", "art-77", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-77:004", "art-77", .umbral, "general", .centavosUsd, none, (some ⟨.le, 3000000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-77:005", "art-77", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-77:006", "art-77", .tasa, "general", .puntosBase, (some ⟨.gt, 5000, 1⟩), none, false, false, "mayor"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-80:001", "art-80", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-81:001", "art-81", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:001", "art-82", .tasa, "administracion", .puntosBase, (some ⟨.eq, 15000, 1⟩), (some ⟨.eq, 15000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:002", "art-82", .tasa, "administracion", .puntosBase, (some ⟨.eq, 15000, 1⟩), (some ⟨.eq, 15000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:003", "art-82", .tasa, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:004", "art-82", .tasa, "general", .puntosBase, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:005", "art-82", .tasa, "general", .puntosBase, (some ⟨.eq, 30000, 1⟩), (some ⟨.eq, 30000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:006", "art-82", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:007", "art-82", .umbral, "general", .centavosUsd, none, (some ⟨.le, 2000000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:008", "art-82", .tasa, "general", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:009", "art-82", .umbral, "general", .centavosUsd, none, (some ⟨.le, 3000000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:010", "art-82", .tasa, "general", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:011", "art-82", .umbral, "general", .centavosUsd, (some ⟨.gt, 2000000, 1⟩), none, false, false, "superior"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:012", "art-82", .umbral, "general", .centavosUsd, none, (some ⟨.le, 3000000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:013", "art-82", .tasa, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:014", "art-82", .umbral, "general", .centavosUsd, (some ⟨.gt, 3000000, 1⟩), none, false, false, "superior"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:015", "art-82", .umbral, "general", .centavosUsd, none, (some ⟨.le, 4000000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:016", "art-82", .tasa, "general", .puntosBase, (some ⟨.eq, 1500, 1⟩), (some ⟨.eq, 1500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:017", "art-82", .umbral, "general", .centavosUsd, (some ⟨.gt, 4000000, 1⟩), none, false, false, "superior"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:018", "art-82", .umbral, "general", .centavosUsd, none, (some ⟨.le, 5000000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:019", "art-82", .tasa, "general", .puntosBase, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:020", "art-82", .umbral, "general", .centavosUsd, (some ⟨.gt, 5000000, 1⟩), none, false, false, "superior"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:021", "art-82", .umbral, "general", .centavosUsd, none, (some ⟨.le, 6000000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:022", "art-82", .tasa, "general", .puntosBase, (some ⟨.eq, 2500, 1⟩), (some ⟨.eq, 2500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:023", "art-82", .umbral, "general", .centavosUsd, (some ⟨.gt, 6000000, 1⟩), none, false, false, "superior"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:024", "art-82", .umbral, "general", .centavosUsd, none, (some ⟨.le, 7000000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:025", "art-82", .tasa, "general", .puntosBase, (some ⟨.eq, 3000, 1⟩), (some ⟨.eq, 3000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:026", "art-82", .umbral, "general", .centavosUsd, (some ⟨.gt, 7000000, 1⟩), none, false, false, "superior"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:027", "art-82", .tasa, "general", .puntosBase, (some ⟨.eq, 3500, 1⟩), (some ⟨.eq, 3500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:028", "art-82", .tasa, "general", .puntosBase, (some ⟨.eq, 1500, 1⟩), (some ⟨.eq, 1500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:029", "art-82", .umbral, "general", .centavosUsd, none, (some ⟨.le, 4000000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:030", "art-82", .tasa, "general", .puntosBase, (some ⟨.eq, 1500, 1⟩), (some ⟨.eq, 1500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:031", "art-82", .tasa, "general", .puntosBase, (some ⟨.eq, 1500, 1⟩), (some ⟨.eq, 1500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:032", "art-82", .tasa, "general", .puntosBase, (some ⟨.eq, 3000, 1⟩), (some ⟨.eq, 3000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:033", "art-82", .umbral, "general", .centavosUsd, (some ⟨.eq, 16, 1⟩), (some ⟨.eq, 16, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:034", "art-82", .umbral, "general", .centavosUsd, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:035", "art-82", .tasa, "general", .puntosBase, (some ⟨.eq, 7500, 1⟩), (some ⟨.eq, 7500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:036", "art-82", .umbral, "general", .centavosUsd, (some ⟨.eq, 1308, 1⟩), (some ⟨.eq, 1308, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:037", "art-82", .tasa, "general", .puntosBase, (some ⟨.eq, 7500, 1⟩), (some ⟨.eq, 7500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:038", "art-82", .umbral, "general", .centavosUsd, (some ⟨.eq, 150, 1⟩), (some ⟨.eq, 150, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:039", "art-82", .tasa, "general", .puntosBase, (some ⟨.eq, 7500, 1⟩), (some ⟨.eq, 7500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:040", "art-82", .tasa, "general", .puntosBase, none, (some ⟨.le, 5000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:041", "art-82", .tasa, "general", .puntosBase, none, (some ⟨.lt, 7000, 1⟩), false, false, "menos de"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:042", "art-82", .umbral, "general", .centavosUsd, (some ⟨.eq, 18, 1⟩), (some ⟨.eq, 18, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:043", "art-82", .umbral, "general", .centavosUsd, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-82:044", "art-82", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-83:001", "art-83", .plazo, "general", .meses, (some ⟨.gt, 1, 1⟩), none, false, false, "mayor"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-83:002", "art-83", .plazo, "general", .meses, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-85:001", "art-85", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-89:001", "art-89", .plazo, "general", .horas, none, (some ⟨.le, 24, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-97-innum-1:001", "art-97-innum-1", .tasa, "contribuyente", .puntosBase, none, (some ⟨.le, 1000, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-97-3:001", "art-97-3", .umbral, "general", .centavosUsd, none, (some ⟨.le, 30000000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-97-3:002", "art-97-3", .umbral, "general", .centavosUsd, none, (some ⟨.le, 2000000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-97-4:001", "art-97-4", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-97-5:001", "art-97-5", .plazo, "contribuyente", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-97-5:002", "art-97-5", .umbral, "contribuyente", .centavosUsd, none, (some ⟨.le, 30000000, 1⟩), false, false, "no superior"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-97-6:001", "art-97-6", .umbral, "general", .centavosUsd, none, (some ⟨.le, 2000000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-97-6:002", "art-97-6", .tasa, "general", .puntosBase, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-97-6:003", "art-97-6", .tasa, "general", .puntosBase, (some ⟨.eq, 125, 1⟩), (some ⟨.eq, 125, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-97-6:004", "art-97-6", .tasa, "general", .puntosBase, (some ⟨.eq, 150, 1⟩), (some ⟨.eq, 150, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-97-6:005", "art-97-6", .tasa, "general", .puntosBase, (some ⟨.eq, 175, 1⟩), (some ⟨.eq, 175, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-97-6:006", "art-97-6", .tasa, "general", .puntosBase, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-97-6:007", "art-97-6", .umbral, "juez", .centavosUsd, (some ⟨.gt, 30000000, 1⟩), none, false, false, "superior"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-97-7:001", "art-97-7", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-97-9:001", "art-97-9", .tasa, "general", .puntosBase, (some ⟨.eq, 0, 1⟩), (some ⟨.eq, 0, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-98-innum-1:001", "art-98-innum-1", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-98-innum-2:001", "art-98-innum-2", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-100:001", "art-100", .sancion, "general", .puntosBase, (some ⟨.eq, 300, 1⟩), (some ⟨.eq, 300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-100:002", "art-100", .sancion, "general", .puntosBase, none, (some ⟨.le, 10000, 1⟩), false, false, "no exceda"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-100:003", "art-100", .tasa, "contribuyente", .puntosBase, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-100:004", "art-100", .tasa, "contribuyente", .puntosBase, none, (some ⟨.le, 500, 1⟩), false, false, "no exceder"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-100:005", "art-100", .tasa, "contribuyente", .puntosBase, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-101:001", "art-101", .plazo, "administracion", .anios, none, (some ⟨.le, 6, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-103:001", "art-103", .umbral, "general", .centavosUsd, (some ⟨.gt, 50000, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-103:002", "art-103", .umbral, "general", .centavosUsd, (some ⟨.gt, 50000, 1⟩), none, false, false, "superior"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-103-innum-1:001", "art-103-innum-1", .sancion, "trabajador", .sbu, (some ⟨.ge, 100, 1⟩), (some ⟨.le, 3000, 1⟩), false, true, "rango"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-105:001", "art-105", .sancion, "administracion", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-105-innum-1:001", "art-105-innum-1", .sancion, "administracion", .puntosBase, (some ⟨.eq, 50, 1⟩), (some ⟨.eq, 50, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-105-innum-1:002", "art-105-innum-1", .sancion, "general", .sbu, none, (some ⟨.le, 207500, 1⟩), false, false, "no exceder"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-105-innum-1:003", "art-105-innum-1", .tasa, "administracion", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-106:001", "art-106", .sancion, "trabajador", .sbu, none, (some ⟨.le, 1000, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-106:002", "art-106", .sancion, "trabajador", .sbu, (some ⟨.ge, 10000, 1⟩), (some ⟨.le, 50000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-106:003", "art-106", .plazo, "administracion", .diasHabiles, (some ⟨.ge, 10, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-107-a:001", "art-107-a", .plazo, "contribuyente", .diasHabiles, none, (some ⟨.le, 20, 1⟩), false, true, "no mayor de"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-107-c:001", "art-107-c", .plazo, "contribuyente", .diasHabiles, none, (some ⟨.le, 20, 1⟩), false, true, "no mayor de"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-107-d:001", "art-107-d", .plazo, "contribuyente", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-110:001", "art-110", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-111:001", "art-111", .sancion, "administracion", .centavosUsd, (some ⟨.ge, 2368, 1⟩), (some ⟨.le, 47368, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-111:002", "art-111", .sancion, "administracion", .centavosUsd, (some ⟨.ge, 2368, 1⟩), (some ⟨.le, 47368, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-117:001", "art-117", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-regimen-tributario-interno:art-119:001", "art-119", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-regimen-tributario-interno:disposicion-general-unica:001", "disposicion-general-unica", .tasa, "administracion", .puntosBase, none, (some ⟨.le, 5000, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-de-regimen-tributario-interno:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .tasa, "general", .puntosBase, (some ⟨.eq, 2500, 1⟩), (some ⟨.eq, 2500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:disposicion-transitoria-primera:002", "disposicion-transitoria-primera", .tasa, "general", .puntosBase, (some ⟨.eq, 3600, 1⟩), (some ⟨.eq, 3600, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .tasa, "general", .puntosBase, (some ⟨.eq, 8731, 1⟩), (some ⟨.eq, 8731, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .tasa, "general", .puntosBase, (some ⟨.eq, 8600, 1⟩), (some ⟨.eq, 8600, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:disposicion-transitoria-novena:001", "disposicion-transitoria-novena", .tasa, "institucion_financiera", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:disposicion-transitoria-novena:002", "disposicion-transitoria-novena", .tasa, "general", .puntosBase, (some ⟨.eq, 2500, 1⟩), (some ⟨.eq, 2500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:disposicion-transitoria-cuarta-2:001", "disposicion-transitoria-cuarta-2", .plazo, "administracion", .meses, none, (some ⟨.le, 6, 1⟩), false, true, "no mayor de"⟩,
      ⟨"ley-de-regimen-tributario-interno:disposicion-transitoria-segunda-2:001", "disposicion-transitoria-segunda-2", .plazo, "administracion", .diasHabiles, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, true, "exacto"⟩,
      ⟨"ley-de-regimen-tributario-interno:disposicion-transitoria-quinta-2:001", "disposicion-transitoria-quinta-2", .tasa, "persona_juridica", .puntosBase, (some ⟨.ge, 4440, 1⟩), none, false, true, "rótulo mínimo"⟩
    ]
  }

def modelosShard02 : List ModeloNorma := [
  modelo_codigo_tributario,
  modelo_decreto_ley_de_urgencia_economica_de_creacion_del_impuesto_redimi,
  modelo_ley_de_condonacion_de_tributos_intereses_de_mora_y_multas_por_ob,
  modelo_ley_de_condonacion_del_pago_de_los_intereses_normales_y_de_mora_d,
  modelo_ley_de_control_tributario_y_financiero,
  modelo_ley_de_creacion_de_fondos_de_desarrollo_gremial_agropecuario,
  modelo_ley_de_creacion_de_fondos_para_el_desarrollo_de_la_infancia,
  modelo_ley_de_creacion_del_fondo_nacional_de_modernizacion_y_ampliacion,
  modelo_ley_de_creacion_del_fondo_nacional_para_la_nutricion_y_proteccion,
  modelo_ley_de_creacion_del_impuesto_para_la_vivienda_rural_de_interes_so,
  modelo_ley_de_creacion_del_servicio_de_rentas_internas,
  modelo_ley_de_derechos_consulares,
  modelo_ley_de_fortalecimiento_y_sostenibilidad_crediticia,
  modelo_ley_de_incentivos_tributarios_por_la_conservacion_de_las_areas_hi,
  modelo_ley_de_incremento_de_rentas_para_la_junta_de_recursos_hidraulicos,
  modelo_ley_de_reforma_tributaria,
  modelo_ley_de_regimen_tributario_interno
]

noncomputable def shard02FielAlCorpus : Bool :=
  modeloFielAlCorpus modelo_codigo_tributario LeyesEc.Corpus.«codigo-tributario» &&
  modeloFielAlCorpus modelo_decreto_ley_de_urgencia_economica_de_creacion_del_impuesto_redimi LeyesEc.Corpus.«decreto-ley-de-urgencia-economica-de-creacion-del-impuesto-redimi» &&
  modeloFielAlCorpus modelo_ley_de_condonacion_de_tributos_intereses_de_mora_y_multas_por_ob LeyesEc.Corpus.«ley-de-condonacion-de-tributos-intereses-de-mora-y-multas-por-ob» &&
  modeloFielAlCorpus modelo_ley_de_condonacion_del_pago_de_los_intereses_normales_y_de_mora_d LeyesEc.Corpus.«ley-de-condonacion-del-pago-de-los-intereses-normales-y-de-mora-d» &&
  modeloFielAlCorpus modelo_ley_de_control_tributario_y_financiero LeyesEc.Corpus.«ley-de-control-tributario-y-financiero» &&
  modeloFielAlCorpus modelo_ley_de_creacion_de_fondos_de_desarrollo_gremial_agropecuario LeyesEc.Corpus.«ley-de-creacion-de-fondos-de-desarrollo-gremial-agropecuario» &&
  modeloFielAlCorpus modelo_ley_de_creacion_de_fondos_para_el_desarrollo_de_la_infancia LeyesEc.Corpus.«ley-de-creacion-de-fondos-para-el-desarrollo-de-la-infancia» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_fondo_nacional_de_modernizacion_y_ampliacion LeyesEc.Corpus.«ley-de-creacion-del-fondo-nacional-de-modernizacion-y-ampliacion» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_fondo_nacional_para_la_nutricion_y_proteccion LeyesEc.Corpus.«ley-de-creacion-del-fondo-nacional-para-la-nutricion-y-proteccion» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_impuesto_para_la_vivienda_rural_de_interes_so LeyesEc.Corpus.«ley-de-creacion-del-impuesto-para-la-vivienda-rural-de-interes-so» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_servicio_de_rentas_internas LeyesEc.Corpus.«ley-de-creacion-del-servicio-de-rentas-internas» &&
  modeloFielAlCorpus modelo_ley_de_derechos_consulares LeyesEc.Corpus.«ley-de-derechos-consulares» &&
  modeloFielAlCorpus modelo_ley_de_fortalecimiento_y_sostenibilidad_crediticia LeyesEc.Corpus.«ley-de-fortalecimiento-y-sostenibilidad-crediticia» &&
  modeloFielAlCorpus modelo_ley_de_incentivos_tributarios_por_la_conservacion_de_las_areas_hi LeyesEc.Corpus.«ley-de-incentivos-tributarios-por-la-conservacion-de-las-areas-hi» &&
  modeloFielAlCorpus modelo_ley_de_incremento_de_rentas_para_la_junta_de_recursos_hidraulicos LeyesEc.Corpus.«ley-de-incremento-de-rentas-para-la-junta-de-recursos-hidraulicos» &&
  modeloFielAlCorpus modelo_ley_de_reforma_tributaria LeyesEc.Corpus.«ley-de-reforma-tributaria» &&
  modeloFielAlCorpus modelo_ley_de_regimen_tributario_interno LeyesEc.Corpus.«ley-de-regimen-tributario-interno»

theorem shard02_fiel_al_corpus :
    shard02FielAlCorpus = true := by
  decide +kernel

end LeyesEc.Ejecutable.A1.Normas02
