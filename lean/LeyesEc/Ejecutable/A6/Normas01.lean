-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Corpus.C03
import LeyesEc.Corpus.C05
import LeyesEc.Corpus.C06
import LeyesEc.Corpus.C10
import LeyesEc.Corpus.C11
import LeyesEc.Corpus.C12

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Ejecutable.A6.Normas01

open LeyesEc.Ejecutable

def modelo_codigo_organico_del_ambiente : ModeloNorma :=
  { slug := "codigo-organico-del-ambiente"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 402
    totalUnidadesVigentes := 399
    articulosEjecutables := ["art-1", "art-2", "art-3", "art-8", "art-9", "art-10", "art-11", "art-13", "art-17", "art-26", "art-27", "art-28", "art-29", "art-37", "art-39", "art-41", "art-43", "art-48", "art-49", "art-50", "art-54", "art-55", "art-57", "art-59", "art-63i", "art-64", "art-66", "art-67", "art-68", "art-69", "art-70", "art-72", "art-78", "art-80", "art-81", "art-93", "art-94", "art-99", "art-100", "art-105", "art-106", "art-108", "art-109", "art-114", "art-116", "art-120", "art-123", "art-128", "art-134", "art-135", "art-139", "art-143", "art-145", "art-145e", "art-145f", "art-146", "art-147", "art-149", "art-150", "art-151", "art-155", "art-157e", "art-159", "art-161", "art-162", "art-165", "art-170", "art-173", "art-175", "art-176", "art-177", "art-179", "art-180", "art-183", "art-185", "art-186", "art-187", "art-189", "art-190", "art-196", "art-203", "art-205", "art-206", "art-207", "art-208", "art-210", "art-213", "art-214", "art-218", "art-219", "art-222", "art-223", "art-226", "art-227", "art-231", "art-237", "art-242", "art-245", "art-246", "art-249", "art-250", "art-252", "art-253-2", "art-253-3", "art-254-2", "art-256", "art-258", "art-262", "art-263", "art-264", "art-265", "art-267", "art-269", "art-271", "art-272", "art-274", "art-275", "art-278", "art-281", "art-290", "art-291", "art-292", "art-292-a", "art-293", "art-295", "art-296", "art-301", "art-303", "art-304", "art-307", "art-308", "art-309", "art-313", "art-317", "art-321", "art-323", "art-324", "art-325", "art-326", "art-327", "art-328", "art-331", "art-332", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-novena", "disposicion-transitoria-decima", "disposicion-transitoria-decima-tercera", "disposicion-transitoria-decima-cuarta", "disposicion-final-unica"]
    articulosL4 := ["art-4", "art-5", "art-6", "art-7", "art-12", "art-14", "art-15", "art-18", "art-19", "art-20", "art-21", "art-22", "art-23", "art-24", "art-25", "art-30", "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-38", "art-40", "art-42", "art-46", "art-47", "art-51", "art-52", "art-53", "art-56", "art-58", "art-60", "art-61", "art-62", "art-63", "art-63a", "art-63b", "art-63c", "art-63d", "art-63e", "art-63f", "art-63g", "art-63h", "art-63j", "art-63k", "art-63l", "art-63m", "art-63n", "art-63o", "art-65", "art-71", "art-73", "art-74", "art-75", "art-76", "art-77", "art-79", "art-82", "art-83", "art-84", "art-85", "art-86", "art-87", "art-88", "art-89", "art-90", "art-91", "art-92", "art-95", "art-96", "art-97", "art-102", "art-103", "art-107", "art-110", "art-111", "art-112", "art-113", "art-115", "art-117", "art-118", "art-119", "art-122", "art-124", "art-125", "art-126", "art-127", "art-129", "art-130", "art-131", "art-132", "art-133", "art-136", "art-137", "art-138", "art-140", "art-141", "art-142", "art-144", "art-145a", "art-145b", "art-145c", "art-145d", "art-148", "art-152", "art-153", "art-154", "art-156", "art-157", "art-157a", "art-157b", "art-157c", "art-157d", "art-158", "art-163", "art-164", "art-167", "art-168", "art-169", "art-171", "art-172", "art-174", "art-178", "art-181", "art-182", "art-188", "art-191", "art-192", "art-193", "art-194", "art-195", "art-197", "art-198", "art-199", "art-200", "art-201", "art-202", "art-204", "art-209", "art-212", "art-215", "art-216", "art-217", "art-220", "art-221", "art-224", "art-225", "art-228", "art-229", "art-230", "art-232", "art-233", "art-234", "art-235", "art-236", "art-238", "art-239", "art-240", "art-241", "art-243", "art-244", "art-247", "art-248", "art-251", "art-251-1", "art-251-2", "art-253", "art-253-1", "art-254", "art-254-1", "art-255", "art-255-1", "art-257", "art-259", "art-259-1", "art-260", "art-261", "art-266", "art-268", "art-270", "art-276", "art-277", "art-279", "art-280", "art-282", "art-283", "art-284", "art-285", "art-286", "art-287", "art-288", "art-289", "art-294", "art-297", "art-298", "art-299", "art-300", "art-302", "art-305", "art-306", "art-310", "art-311", "art-312", "art-314", "art-315", "art-316", "art-318", "art-319", "art-320", "art-322", "art-329", "art-330", "disposicion-general-primera", "disposicion-general-segunda"]
    articulosEstructurales := ["art-16", "art-44", "art-45", "art-98", "art-101", "art-160", "art-166", "art-211", "art-273", "disposicion-transitoria-primera", "disposicion-transitoria-decima-primera", "disposicion-transitoria-decima-segunda", "disposicion-reformatoria-primera", "disposicion-reformatoria-segunda", "disposicion-reformatoria-tercera", "disposicion-reformatoria-cuarta", "disposicion-reformatoria-quinta", "disposicion-reformatoria-sexta", "disposicion-reformatoria-septima", "disposicion-reformatoria-octava", "disposicion-reformatoria-novena", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-derogatoria-tercera", "disposicion-derogatoria-cuarta", "disposicion-derogatoria-quinta", "disposicion-derogatoria-sexta", "disposicion-derogatoria-septima", "glosario-de-terminos"]
    reglas := [
      ⟨"codigo-organico-del-ambiente:art-1:001", "art-1", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-2:001", "art-2", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-3:001", "art-3", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-8:001", "art-8", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-9:001", "art-9", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-10:001", "art-10", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-11:001", "art-11", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-13:001", "art-13", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-17:001", "art-17", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-26:001", "art-26", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-27:001", "art-27", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"codigo-organico-del-ambiente:art-28:001", "art-28", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-29:001", "art-29", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-37:001", "art-37", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"codigo-organico-del-ambiente:art-39:001", "art-39", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-41:001", "art-41", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-43:001", "art-43", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-48:001", "art-48", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-49:001", "art-49", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"codigo-organico-del-ambiente:art-50:001", "art-50", .plazo, "administracion", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "antes del acto"⟩,
      ⟨"codigo-organico-del-ambiente:art-54:001", "art-54", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"codigo-organico-del-ambiente:art-55:001", "art-55", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-57:001", "art-57", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-59:001", "art-59", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-63i:001", "art-63i", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-64:001", "art-64", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-66:001", "art-66", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-67:001", "art-67", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"codigo-organico-del-ambiente:art-68:001", "art-68", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-69:001", "art-69", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"codigo-organico-del-ambiente:art-70:001", "art-70", .prohibicion, "administracion", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"codigo-organico-del-ambiente:art-72:001", "art-72", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-78:001", "art-78", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"codigo-organico-del-ambiente:art-80:001", "art-80", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-81:001", "art-81", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-93:001", "art-93", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-94:001", "art-94", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"codigo-organico-del-ambiente:art-99:001", "art-99", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"codigo-organico-del-ambiente:art-100:001", "art-100", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-105:001", "art-105", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-106:001", "art-106", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-108:001", "art-108", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"codigo-organico-del-ambiente:art-109:001", "art-109", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-114:001", "art-114", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-116:001", "art-116", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-120:001", "art-120", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-123:001", "art-123", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-128:001", "art-128", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-134:001", "art-134", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-135:001", "art-135", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"codigo-organico-del-ambiente:art-139:001", "art-139", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-143:001", "art-143", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-145:001", "art-145", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-145e:001", "art-145e", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"codigo-organico-del-ambiente:art-145f:001", "art-145f", .prohibicion, "persona_juridica", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"codigo-organico-del-ambiente:art-146:001", "art-146", .prohibicion, "general", .otra, none, none, false, false, "prohibicion_expresa"⟩,
      ⟨"codigo-organico-del-ambiente:art-147:001", "art-147", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"codigo-organico-del-ambiente:art-149:001", "art-149", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-150:001", "art-150", .obligacion, "persona_juridica", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-151:001", "art-151", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-155:001", "art-155", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"codigo-organico-del-ambiente:art-157e:001", "art-157e", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-159:001", "art-159", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-161:001", "art-161", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"codigo-organico-del-ambiente:art-162:001", "art-162", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-165:001", "art-165", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-170:001", "art-170", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-173:001", "art-173", .obligacion, "persona_juridica", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-175:001", "art-175", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-176:001", "art-176", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-177:001", "art-177", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-179:001", "art-179", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-180:001", "art-180", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-183:001", "art-183", .tasa, "general", .puntosBase, (some ⟨.ge, 20000, 3⟩), none, false, false, "al menos"⟩,
      ⟨"codigo-organico-del-ambiente:art-185:001", "art-185", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-186:001", "art-186", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-187:001", "art-187", .plazo, "general", .dias, none, (some ⟨.le, 10, 1⟩), false, false, "hasta"⟩,
      ⟨"codigo-organico-del-ambiente:art-189:001", "art-189", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-190:001", "art-190", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-196:001", "art-196", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-203:001", "art-203", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-205:001", "art-205", .obligacion, "persona_juridica", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-206:001", "art-206", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"codigo-organico-del-ambiente:art-207:001", "art-207", .obligacion, "persona_juridica", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-208:001", "art-208", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-210:001", "art-210", .obligacion, "persona_juridica", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-213:001", "art-213", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-214:001", "art-214", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-218:001", "art-218", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-219:001", "art-219", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"codigo-organico-del-ambiente:art-222:001", "art-222", .prohibicion, "persona_natural", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"codigo-organico-del-ambiente:art-223:001", "art-223", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-226:001", "art-226", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-227:001", "art-227", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"codigo-organico-del-ambiente:art-231:001", "art-231", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-237:001", "art-237", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-242:001", "art-242", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-245:001", "art-245", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-246:001", "art-246", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-249:001", "art-249", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-250:001", "art-250", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-252:001", "art-252", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-253-2:001", "art-253-2", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-253-3:001", "art-253-3", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-254-2:001", "art-254-2", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-256:001", "art-256", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-258:001", "art-258", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-262:001", "art-262", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-263:001", "art-263", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-264:001", "art-264", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-265:001", "art-265", .prohibicion, "general", .otra, none, none, false, false, "prohibicion_expresa"⟩,
      ⟨"codigo-organico-del-ambiente:art-267:001", "art-267", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-269:001", "art-269", .prohibicion, "administracion", .otra, none, none, false, false, "prohibicion_expresa"⟩,
      ⟨"codigo-organico-del-ambiente:art-271:001", "art-271", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-272:001", "art-272", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-274:001", "art-274", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-275:001", "art-275", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-278:001", "art-278", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-281:001", "art-281", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-290:001", "art-290", .obligacion, "persona_juridica", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-291:001", "art-291", .plazo, "general", .horas, none, (some ⟨.le, 24, 1⟩), false, true, "dentro de"⟩,
      ⟨"codigo-organico-del-ambiente:art-292:001", "art-292", .obligacion, "persona_juridica", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-292-a:001", "art-292-a", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-293:001", "art-293", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-295:001", "art-295", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-296:001", "art-296", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-301:001", "art-301", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-303:001", "art-303", .umbral, "general", .sbu, (some ⟨.gt, 300, 1⟩), none, false, false, "exceder"⟩,
      ⟨"codigo-organico-del-ambiente:art-303:002", "art-303", .tasa, "general", .puntosBase, (some ⟨.eq, 3000, 1⟩), (some ⟨.eq, 3000, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-organico-del-ambiente:art-304:001", "art-304", .umbral, "juez", .sbu, (some ⟨.ge, 1000, 1⟩), (some ⟨.le, 5000, 1⟩), false, false, "rango"⟩,
      ⟨"codigo-organico-del-ambiente:art-307:001", "art-307", .obligacion, "persona_juridica", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-308:001", "art-308", .obligacion, "persona_juridica", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-309:001", "art-309", .plazo, "general", .diasHabiles, none, (some ⟨.le, 10, 1⟩), false, false, "dentro de"⟩,
      ⟨"codigo-organico-del-ambiente:art-313:001", "art-313", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:art-317:001", "art-317", .plazo, "persona_juridica", .horas, none, (some ⟨.le, 24, 1⟩), false, false, "dentro de"⟩,
      ⟨"codigo-organico-del-ambiente:art-321:001", "art-321", .plazo, "general", .horas, (some ⟨.ge, 200, 1⟩), (some ⟨.le, 500, 1⟩), false, false, "rango"⟩,
      ⟨"codigo-organico-del-ambiente:art-323:001", "art-323", .umbral, "general", .fraccionBasica, (some ⟨.ge, 0, 1⟩), (some ⟨.le, 100, 1⟩), false, false, "rango"⟩,
      ⟨"codigo-organico-del-ambiente:art-323:002", "art-323", .umbral, "general", .fraccionBasica, (some ⟨.ge, 100, 1⟩), (some ⟨.le, 500, 1⟩), false, false, "rango"⟩,
      ⟨"codigo-organico-del-ambiente:art-323:003", "art-323", .umbral, "general", .fraccionBasica, (some ⟨.ge, 500, 1⟩), (some ⟨.le, 1000, 1⟩), false, false, "rango"⟩,
      ⟨"codigo-organico-del-ambiente:art-323:004", "art-323", .umbral, "general", .fraccionBasica, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-organico-del-ambiente:art-324:001", "art-324", .sancion, "general", .sbu, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-organico-del-ambiente:art-324:002", "art-324", .sancion, "general", .sbu, (some ⟨.eq, 150, 1⟩), (some ⟨.eq, 150, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-organico-del-ambiente:art-324:003", "art-324", .sancion, "general", .sbu, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-organico-del-ambiente:art-324:004", "art-324", .sancion, "general", .sbu, (some ⟨.eq, 250, 1⟩), (some ⟨.eq, 250, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-organico-del-ambiente:art-325:001", "art-325", .sancion, "general", .sbu, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-organico-del-ambiente:art-325:002", "art-325", .sancion, "general", .sbu, (some ⟨.eq, 1500, 1⟩), (some ⟨.eq, 1500, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-organico-del-ambiente:art-325:003", "art-325", .sancion, "general", .sbu, (some ⟨.eq, 3500, 1⟩), (some ⟨.eq, 3500, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-organico-del-ambiente:art-325:004", "art-325", .sancion, "general", .sbu, (some ⟨.eq, 7500, 1⟩), (some ⟨.eq, 7500, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-organico-del-ambiente:art-326:001", "art-326", .sancion, "general", .sbu, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-organico-del-ambiente:art-326:002", "art-326", .sancion, "general", .sbu, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-organico-del-ambiente:art-326:003", "art-326", .sancion, "general", .sbu, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-organico-del-ambiente:art-326:004", "art-326", .sancion, "general", .sbu, (some ⟨.eq, 20000, 1⟩), (some ⟨.eq, 20000, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-organico-del-ambiente:art-327:001", "art-327", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-organico-del-ambiente:art-327:002", "art-327", .sancion, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-organico-del-ambiente:art-328:001", "art-328", .plazo, "general", .dias, none, (some ⟨.le, 15, 1⟩), false, false, "dentro de"⟩,
      ⟨"codigo-organico-del-ambiente:art-328:002", "art-328", .tasa, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-organico-del-ambiente:art-331:001", "art-331", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-organico-del-ambiente:art-332:001", "art-332", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"codigo-organico-del-ambiente:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .dias, (some ⟨.eq, 365, 1⟩), (some ⟨.eq, 365, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-organico-del-ambiente:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "administracion", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-organico-del-ambiente:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-organico-del-ambiente:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-organico-del-ambiente:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "general", .anios, none, (some ⟨.le, 4, 1⟩), false, true, "dentro de"⟩,
      ⟨"codigo-organico-del-ambiente:disposicion-transitoria-septima:001", "disposicion-transitoria-septima", .plazo, "administracion", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-organico-del-ambiente:disposicion-transitoria-octava:001", "disposicion-transitoria-octava", .plazo, "general", .dias, (some ⟨.eq, 365, 1⟩), (some ⟨.eq, 365, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-organico-del-ambiente:disposicion-transitoria-novena:001", "disposicion-transitoria-novena", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-organico-del-ambiente:disposicion-transitoria-decima:001", "disposicion-transitoria-decima", .plazo, "administracion", .diasHabiles, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-organico-del-ambiente:disposicion-transitoria-decima-tercera:001", "disposicion-transitoria-decima-tercera", .plazo, "administracion", .dias, (some ⟨.eq, 365, 1⟩), (some ⟨.eq, 365, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-organico-del-ambiente:disposicion-transitoria-decima-cuarta:001", "disposicion-transitoria-decima-cuarta", .plazo, "administracion", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"codigo-organico-del-ambiente:disposicion-final-unica:001", "disposicion-final-unica", .plazo, "general", .meses, (some ⟨.ge, 12, 1⟩), none, false, false, "cumplido"⟩
    ]
  }

def modelo_declarase_obligatoria_para_todo_el_pais_la_yodizacion_de_la_sal_p : ModeloNorma :=
  { slug := "declarase-obligatoria-para-todo-el-pais-la-yodizacion-de-la-sal-p"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 5
    totalUnidadesVigentes := 5
    articulosEjecutables := ["art-2"]
    articulosL4 := ["art-1", "art-3", "art-4"]
    articulosEstructurales := ["art-5"]
    reglas := [
      ⟨"declarase-obligatoria-para-todo-el-pais-la-yodizacion-de-la-sal-p:art-2:001", "art-2", .plazo, "persona_natural", .anios, (some ⟨.ge, 1, 1⟩), none, false, false, "desde"⟩
    ]
  }

def modelo_ley_constitutiva_de_la_direccion_de_industria_aeronautica_de_la_f : ModeloNorma :=
  { slug := "ley-constitutiva-de-la-direccion-de-industria-aeronautica-de-la-f"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 16
    totalUnidadesVigentes := 15
    articulosEjecutables := ["art-10"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-11", "art-12", "art-13", "art-14"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-constitutiva-de-la-direccion-de-industria-aeronautica-de-la-f:art-10:001", "art-10", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_constitutiva_del_instituto_nacional_de_investigaciones_agrope : ModeloNorma :=
  { slug := "ley-constitutiva-del-instituto-nacional-de-investigaciones-agrope"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 17
    totalUnidadesVigentes := 15
    articulosEjecutables := ["art-6", "art-9", "art-12"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-8", "art-10", "art-11", "art-13", "art-14"]
    articulosEstructurales := ["disposicion-final-primera", "disposicion-final-segunda"]
    reglas := [
      ⟨"ley-constitutiva-del-instituto-nacional-de-investigaciones-agrope:art-6:001", "art-6", .plazo, "general", .meses, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-constitutiva-del-instituto-nacional-de-investigaciones-agrope:art-9:001", "art-9", .plazo, "general", .anios, (some ⟨.ge, 10, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-constitutiva-del-instituto-nacional-de-investigaciones-agrope:art-12:001", "art-12", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩
    ]
  }

def modelo_ley_de_aprovisionamiento_y_utilizacion_de_sangre_y_sus_derivados : ModeloNorma :=
  { slug := "ley-de-aprovisionamiento-y-utilizacion-de-sangre-y-sus-derivados"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 3
    totalUnidadesVigentes := 3
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := []
  }

def modelo_ley_de_creacion_de_la_casa_de_montalvo : ModeloNorma :=
  { slug := "ley-de-creacion-de-la-casa-de-montalvo"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 14
    totalUnidadesVigentes := 14
    articulosEjecutables := ["art-6", "art-12", "disposicion-transitoria-unica"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-7", "art-8", "art-9", "art-10", "art-11"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-creacion-de-la-casa-de-montalvo:art-6:001", "art-6", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-creacion-de-la-casa-de-montalvo:art-12:001", "art-12", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-de-creacion-de-la-casa-de-montalvo:disposicion-transitoria-unica:001", "disposicion-transitoria-unica", .umbral, "administracion", .otra, (some ⟨.eq, 30000000, 1⟩), (some ⟨.eq, 30000000, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_creacion_de_la_universidad_bolivariana_del_ecuador : ModeloNorma :=
  { slug := "ley-de-creacion-de-la-universidad-bolivariana-del-ecuador"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 9
    totalUnidadesVigentes := 9
    articulosEjecutables := ["disposicion-transitoria-segunda"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "disposicion-general-unica"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-tercera", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-creacion-de-la-universidad-bolivariana-del-ecuador:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "como máximo"⟩
    ]
  }

def modelo_ley_de_creacion_de_la_universidad_de_investigacion_de_tecnologia : ModeloNorma :=
  { slug := "ley-de-creacion-de-la-universidad-de-investigacion-de-tecnologia"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 11
    totalUnidadesVigentes := 11
    articulosEjecutables := ["disposicion-transitoria-tercera", "disposicion-transitoria-cuarta"]
    articulosL4 := ["art-1", "art-2", "art-3", "disposicion-general-unica"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-creacion-de-la-universidad-de-investigacion-de-tecnologia:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-de-creacion-de-la-universidad-de-investigacion-de-tecnologia:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .dias, (some ⟨.ge, 180, 1⟩), none, false, false, "antes del acto"⟩
    ]
  }

def modelo_ley_de_creacion_de_la_universidad_de_las_artes : ModeloNorma :=
  { slug := "ley-de-creacion-de-la-universidad-de-las-artes"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 11
    totalUnidadesVigentes := 11
    articulosEjecutables := ["disposicion-transitoria-tercera", "disposicion-transitoria-cuarta"]
    articulosL4 := ["art-1", "art-2", "art-3", "disposicion-general-unica"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-creacion-de-la-universidad-de-las-artes:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-de-creacion-de-la-universidad-de-las-artes:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .dias, (some ⟨.ge, 180, 1⟩), none, false, false, "antes del acto"⟩
    ]
  }

def modelo_ley_de_creacion_de_la_universidad_de_seguridad_ciudadana_y_cienci : ModeloNorma :=
  { slug := "ley-de-creacion-de-la-universidad-de-seguridad-ciudadana-y-cienci"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 14
    totalUnidadesVigentes := 13
    articulosEjecutables := ["art-5", "disposicion-general-tercera", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-cuarta"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "disposicion-general-primera", "disposicion-general-segunda"]
    articulosEstructurales := ["disposicion-transitoria-tercera", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-creacion-de-la-universidad-de-seguridad-ciudadana-y-cienci:art-5:001", "art-5", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-creacion-de-la-universidad-de-seguridad-ciudadana-y-cienci:disposicion-general-tercera:001", "disposicion-general-tercera", .obligacion, "militar_policial", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-creacion-de-la-universidad-de-seguridad-ciudadana-y-cienci:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "administracion", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-creacion-de-la-universidad-de-seguridad-ciudadana-y-cienci:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "persona_natural", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-creacion-de-la-universidad-de-seguridad-ciudadana-y-cienci:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "militar_policial", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "como máximo"⟩
    ]
  }

def modelo_ley_de_creacion_de_la_universidad_del_rio_udr : ModeloNorma :=
  { slug := "ley-de-creacion-de-la-universidad-del-rio-udr"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 8
    totalUnidadesVigentes := 8
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "disposicion-general-unica"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-final-unica"]
    reglas := []
  }

def modelo_ley_de_creacion_de_la_universidad_estatal_amazonica : ModeloNorma :=
  { slug := "ley-de-creacion-de-la-universidad-estatal-amazonica"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := ["disposicion-transitoria-unica"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-creacion-de-la-universidad-estatal-amazonica:disposicion-transitoria-unica:001", "disposicion-transitoria-unica", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_creacion_de_la_universidad_intercultural_de_las_nacionalid : ModeloNorma :=
  { slug := "ley-de-creacion-de-la-universidad-intercultural-de-las-nacionalid"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 15
    totalUnidadesVigentes := 13
    articulosEjecutables := ["disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-unica-2021", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-creacion-de-la-universidad-intercultural-de-las-nacionalid:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-creacion-de-la-universidad-intercultural-de-las-nacionalid:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-creacion-de-la-universidad-intercultural-de-las-nacionalid:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-de-creacion-de-la-universidad-intercultural-de-las-nacionalid:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-de-creacion-de-la-universidad-intercultural-de-las-nacionalid:disposicion-transitoria-septima:001", "disposicion-transitoria-septima", .plazo, "general", .anios, none, (some ⟨.le, 3, 1⟩), false, true, "como máximo"⟩
    ]
  }

def modelo_ley_de_creacion_de_la_universidad_nacional_de_educacion_unae : ModeloNorma :=
  { slug := "ley-de-creacion-de-la-universidad-nacional-de-educacion-unae"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 12
    totalUnidadesVigentes := 12
    articulosEjecutables := ["art-4", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta"]
    articulosL4 := ["art-1", "art-2", "art-3", "disposicion-general-unica"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-creacion-de-la-universidad-nacional-de-educacion-unae:art-4:001", "art-4", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-creacion-de-la-universidad-nacional-de-educacion-unae:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-de-creacion-de-la-universidad-nacional-de-educacion-unae:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .dias, (some ⟨.ge, 180, 1⟩), none, false, false, "antes del acto"⟩
    ]
  }

def modelo_ley_de_creacion_de_la_universidad_publica_de_santo_domingo_de_los : ModeloNorma :=
  { slug := "ley-de-creacion-de-la-universidad-publica-de-santo-domingo-de-los"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 15
    totalUnidadesVigentes := 15
    articulosEjecutables := ["disposicion-transitoria-segunda", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "disposicion-general-primera", "disposicion-general-segunda"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-tercera", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-creacion-de-la-universidad-publica-de-santo-domingo-de-los:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-creacion-de-la-universidad-publica-de-santo-domingo-de-los:disposicion-transitoria-segunda:002", "disposicion-transitoria-segunda", .plazo, "general", .anios, none, (some ⟨.le, 3, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-creacion-de-la-universidad-publica-de-santo-domingo-de-los:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-de-creacion-de-la-universidad-publica-de-santo-domingo-de-los:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "general", .dias, (some ⟨.ge, 180, 1⟩), none, false, false, "antes del acto"⟩
    ]
  }

def modelo_ley_de_creacion_de_la_universidad_regional_amazonica_ikiam : ModeloNorma :=
  { slug := "ley-de-creacion-de-la-universidad-regional-amazonica-ikiam"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 11
    totalUnidadesVigentes := 11
    articulosEjecutables := ["disposicion-transitoria-tercera", "disposicion-transitoria-cuarta"]
    articulosL4 := ["art-1", "art-2", "art-3", "disposicion-general-unica"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-creacion-de-la-universidad-regional-amazonica-ikiam:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-de-creacion-de-la-universidad-regional-amazonica-ikiam:disposicion-transitoria-cuarta:001", "disposicion-transitoria-cuarta", .plazo, "general", .dias, (some ⟨.ge, 180, 1⟩), none, false, false, "antes del acto"⟩
    ]
  }

def modelo_ley_de_creacion_del_comite_interinstitucional_de_lucha_antituberc : ModeloNorma :=
  { slug := "ley-de-creacion-del-comite-interinstitucional-de-lucha-antituberc"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 5
    totalUnidadesVigentes := 5
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3"]
    articulosEstructurales := ["art-4", "art-5"]
    reglas := []
  }

def modelo_ley_de_creacion_del_instituto_ecuatoriano_forestal_y_de_areas_nat : ModeloNorma :=
  { slug := "ley-de-creacion-del-instituto-ecuatoriano-forestal-y-de-areas-nat"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 21
    totalUnidadesVigentes := 21
    articulosEjecutables := ["disposicion-transitoria-segunda", "disposicion-transitoria-tercera"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17"]
    articulosEstructurales := ["art-8", "art-9", "disposicion-transitoria-primera", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-creacion-del-instituto-ecuatoriano-forestal-y-de-areas-nat:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-de-creacion-del-instituto-ecuatoriano-forestal-y-de-areas-nat:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_derechos_y_amparo_al_paciente : ModeloNorma :=
  { slug := "ley-de-derechos-y-amparo-al-paciente"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 18
    totalUnidadesVigentes := 18
    articulosEjecutables := ["art-6", "art-9", "art-13", "art-16", "art-17"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-7", "art-8", "art-10", "art-11", "art-12", "art-14", "art-15"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-derechos-y-amparo-al-paciente:art-6:001", "art-6", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-derechos-y-amparo-al-paciente:art-9:001", "art-9", .prohibicion, "administracion", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-derechos-y-amparo-al-paciente:art-13:001", "art-13", .sancion, "administracion", .meses, (some ⟨.ge, 12, 1⟩), (some ⟨.le, 18, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-derechos-y-amparo-al-paciente:art-13:002", "art-13", .sancion, "administracion", .anios, (some ⟨.ge, 4, 1⟩), (some ⟨.le, 6, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-derechos-y-amparo-al-paciente:art-16:001", "art-16", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-derechos-y-amparo-al-paciente:art-17:001", "art-17", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "dentro de"⟩
    ]
  }

def modelo_ley_de_desarrollo_de_puerto_bolivar : ModeloNorma :=
  { slug := "ley-de-desarrollo-de-puerto-bolivar"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 7
    totalUnidadesVigentes := 7
    articulosEjecutables := ["art-1", "art-2"]
    articulosL4 := ["art-3", "art-4", "art-5"]
    articulosEstructurales := ["disposicion-transitoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-desarrollo-de-puerto-bolivar:art-1:001", "art-1", .tasa, "administracion", .puntosBase, (some ⟨.eq, 7000, 1⟩), (some ⟨.eq, 7000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-desarrollo-de-puerto-bolivar:art-1:002", "art-1", .tasa, "administracion", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-desarrollo-de-puerto-bolivar:art-1:003", "art-1", .tasa, "administracion", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-desarrollo-de-puerto-bolivar:art-2:001", "art-2", .tasa, "administracion", .puntosBase, (some ⟨.eq, 7000, 1⟩), (some ⟨.eq, 7000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-desarrollo-de-puerto-bolivar:art-2:002", "art-2", .tasa, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-desarrollo-de-puerto-bolivar:art-2:003", "art-2", .tasa, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-desarrollo-de-puerto-bolivar:art-2:004", "art-2", .tasa, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-desarrollo-de-puerto-bolivar:art-2:005", "art-2", .tasa, "general", .puntosBase, (some ⟨.eq, 9000, 1⟩), (some ⟨.eq, 9000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-desarrollo-de-puerto-bolivar:art-2:006", "art-2", .tasa, "general", .puntosBase, (some ⟨.ge, 1000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-desarrollo-de-puerto-bolivar:art-2:007", "art-2", .tasa, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_desarrollo_del_puerto_de_manta : ModeloNorma :=
  { slug := "ley-de-desarrollo-del-puerto-de-manta"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 7
    totalUnidadesVigentes := 4
    articulosEjecutables := ["art-1", "art-2", "art-6"]
    articulosL4 := ["art-4"]
    articulosEstructurales := []
    reglas := [
      ⟨"ley-de-desarrollo-del-puerto-de-manta:art-1:001", "art-1", .tasa, "general", .puntosBase, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-desarrollo-del-puerto-de-manta:art-2:001", "art-2", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-desarrollo-del-puerto-de-manta:art-6:001", "art-6", .tasa, "general", .puntosBase, (some ⟨.eq, 7000, 1⟩), (some ⟨.eq, 7000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-desarrollo-del-puerto-de-manta:art-6:002", "art-6", .tasa, "administracion", .puntosBase, (some ⟨.eq, 7000, 1⟩), (some ⟨.eq, 7000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-desarrollo-del-puerto-de-manta:art-6:003", "art-6", .tasa, "administracion", .puntosBase, (some ⟨.eq, 3000, 1⟩), (some ⟨.eq, 3000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-desarrollo-del-puerto-de-manta:art-6:004", "art-6", .tasa, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_donantes_voluntarios_de_sangre : ModeloNorma :=
  { slug := "ley-de-donantes-voluntarios-de-sangre"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 5
    totalUnidadesVigentes := 5
    articulosEjecutables := ["art-1"]
    articulosL4 := ["art-2", "art-3", "art-4"]
    articulosEstructurales := ["art-5"]
    reglas := [
      ⟨"ley-de-donantes-voluntarios-de-sangre:art-1:001", "art-1", .umbral, "general", .anios, (some ⟨.ge, 17, 1⟩), none, false, false, "al menos"⟩
    ]
  }

def modelo_ley_de_fomento_apoyo_y_proteccion_a_la_lactancia_materna : ModeloNorma :=
  { slug := "ley-de-fomento-apoyo-y-proteccion-a-la-lactancia-materna"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 15
    totalUnidadesVigentes := 15
    articulosEjecutables := ["art-4", "art-11", "disposicion-transitoria-primera"]
    articulosL4 := ["art-1", "art-3", "art-5", "art-6", "art-8", "art-9", "art-10", "art-12"]
    articulosEstructurales := ["art-2", "art-7", "disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-fomento-apoyo-y-proteccion-a-la-lactancia-materna:art-4:001", "art-4", .umbral, "beneficiario", .anios, (some ⟨.ge, 2, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-de-fomento-apoyo-y-proteccion-a-la-lactancia-materna:art-11:001", "art-11", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-fomento-apoyo-y-proteccion-a-la-lactancia-materna:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-fomento-apoyo-y-proteccion-a-la-lactancia-materna:disposicion-transitoria-primera:002", "disposicion-transitoria-primera", .plazo, "general", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_fomento_de_energias_no_convencionales : ModeloNorma :=
  { slug := "ley-de-fomento-de-energias-no-convencionales"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 8
    totalUnidadesVigentes := 7
    articulosEjecutables := ["art-2", "art-7"]
    articulosL4 := ["art-1", "art-4", "art-5", "art-6"]
    articulosEstructurales := ["art-8"]
    reglas := [
      ⟨"ley-de-fomento-de-energias-no-convencionales:art-2:001", "art-2", .tasa, "administracion", .puntosBase, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-fomento-de-energias-no-convencionales:art-7:001", "art-7", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_fomento_del_libro : ModeloNorma :=
  { slug := "ley-de-fomento-del-libro"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 23
    totalUnidadesVigentes := 10
    articulosEjecutables := ["art-9", "art-12", "art-15"]
    articulosL4 := ["art-6", "art-7", "art-8", "art-10", "art-11", "art-17", "art-19"]
    articulosEstructurales := []
    reglas := [
      ⟨"ley-de-fomento-del-libro:art-9:001", "art-9", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-fomento-del-libro:art-12:001", "art-12", .plazo, "general", .anios, (some ⟨.ge, 2, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-de-fomento-del-libro:art-15:001", "art-15", .plazo, "general", .anios, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_forestacion_y_reforestacion_de_la_provincia_de_loja : ModeloNorma :=
  { slug := "ley-de-forestacion-y-reforestacion-de-la-provincia-de-loja"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 8
    totalUnidadesVigentes := 8
    articulosEjecutables := ["art-4", "art-7"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-5", "art-6"]
    articulosEstructurales := ["disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-forestacion-y-reforestacion-de-la-provincia-de-loja:art-4:001", "art-4", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-forestacion-y-reforestacion-de-la-provincia-de-loja:art-7:001", "art-7", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩
    ]
  }

def modelo_ley_de_fortalecimiento_y_desarrollo_del_transporte_acuatico_y_act : ModeloNorma :=
  { slug := "ley-de-fortalecimiento-y-desarrollo-del-transporte-acuatico-y-act"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 13
    totalUnidadesVigentes := 13
    articulosEjecutables := ["art-6", "art-7", "art-9", "art-11", "art-12"]
    articulosL4 := ["art-1", "art-3", "art-4", "art-5", "art-8", "art-10"]
    articulosEstructurales := ["art-2", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-fortalecimiento-y-desarrollo-del-transporte-acuatico-y-act:art-6:001", "art-6", .plazo, "general", .anios, none, (some ⟨.lt, 10, 1⟩), false, false, "menos de"⟩,
      ⟨"ley-de-fortalecimiento-y-desarrollo-del-transporte-acuatico-y-act:art-6:002", "art-6", .plazo, "general", .anios, none, (some ⟨.le, 10, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-fortalecimiento-y-desarrollo-del-transporte-acuatico-y-act:art-7:001", "art-7", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-de-fortalecimiento-y-desarrollo-del-transporte-acuatico-y-act:art-9:001", "art-9", .tasa, "persona_natural", .puntosBase, (some ⟨.ge, 7000, 1⟩), none, false, true, "al menos"⟩,
      ⟨"ley-de-fortalecimiento-y-desarrollo-del-transporte-acuatico-y-act:art-11:001", "art-11", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-fortalecimiento-y-desarrollo-del-transporte-acuatico-y-act:art-12:001", "art-12", .plazo, "general", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_hidrocarburos : ModeloNorma :=
  { slug := "ley-de-hidrocarburos"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 128
    totalUnidadesVigentes := 112
    articulosEjecutables := ["art-2", "art-3", "art-12", "art-12-a", "art-13", "art-16", "art-20", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-31", "art-45", "art-46", "art-47", "art-48", "art-49", "art-52", "art-53", "art-54", "art-56", "art-64", "art-66", "art-68", "art-74", "art-76", "art-78-innum-3", "art-78-innum-5", "art-78-innum-6", "art-79", "art-80", "art-85", "art-87", "art-89", "art-91", "art-93-a", "art-93-innum-3", "art-94", "disposicion-general-cuarta", "disposicion-general-sexta"]
    articulosL4 := ["art-1", "art-1-a", "art-4", "art-5", "art-9", "art-10", "art-6-a-innum-1", "art-14", "art-15", "art-17", "art-18", "art-19", "art-21", "art-22", "art-30", "art-31-a", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-39", "art-40", "art-41", "art-44", "art-50", "art-51", "art-55", "art-55-innum-1", "art-57", "art-59", "art-60", "art-61", "art-62", "art-64-innum-1", "art-65", "art-67", "art-69", "art-70", "art-71", "art-72", "art-75", "art-78-innum-1", "art-78-innum-2", "art-78-innum-4", "art-82", "art-83", "art-84", "art-86", "art-87-a", "art-88", "art-90", "art-93", "art-93-b", "art-93-c", "art-93-d", "art-93-innum-2", "art-93-innum-4", "disposicion-general-tercera", "disposicion-general-quinta", "disposicion-general-septima"]
    articulosEstructurales := ["art-6", "art-11", "art-6-a", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-hidrocarburos:art-2:001", "art-2", .tasa, "general", .puntosBase, none, (some ⟨.le, 100, 1⟩), false, false, "no más de"⟩,
      ⟨"ley-de-hidrocarburos:art-3:001", "art-3", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-hidrocarburos:art-12:001", "art-12", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-hidrocarburos:art-12-a:001", "art-12-a", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-hidrocarburos:art-13:001", "art-13", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-hidrocarburos:art-16:001", "art-16", .tasa, "administracion", .puntosBase, (some ⟨.eq, 2500, 1⟩), (some ⟨.eq, 2500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-hidrocarburos:art-20:001", "art-20", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-hidrocarburos:art-23:001", "art-23", .plazo, "general", .anios, none, (some ⟨.le, 4, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-hidrocarburos:art-23:002", "art-23", .plazo, "general", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-hidrocarburos:art-23:003", "art-23", .plazo, "general", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-hidrocarburos:art-23:004", "art-23", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-hidrocarburos:art-23:005", "art-23", .plazo, "administracion", .anios, none, (some ⟨.le, 20, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-hidrocarburos:art-23:006", "art-23", .plazo, "general", .anios, none, (some ⟨.le, 4, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-hidrocarburos:art-23:007", "art-23", .plazo, "general", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-hidrocarburos:art-23:008", "art-23", .plazo, "administracion", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-hidrocarburos:art-23:009", "art-23", .plazo, "administracion", .anios, none, (some ⟨.le, 25, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-hidrocarburos:art-24:001", "art-24", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-hidrocarburos:art-25:001", "art-25", .umbral, "general", .centavosUsd, (some ⟨.ge, 18000, 1⟩), none, false, false, "no inferior"⟩,
      ⟨"ley-de-hidrocarburos:art-25:002", "art-25", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-hidrocarburos:art-26:001", "art-26", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-hidrocarburos:art-27:001", "art-27", .tasa, "administracion", .puntosBase, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-hidrocarburos:art-28:001", "art-28", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-hidrocarburos:art-28:002", "art-28", .tasa, "general", .puntosBase, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-hidrocarburos:art-28:003", "art-28", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-hidrocarburos:art-28:004", "art-28", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-hidrocarburos:art-29:001", "art-29", .plazo, "general", .anios, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-hidrocarburos:art-31:001", "art-31", .plazo, "general", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-hidrocarburos:art-31:002", "art-31", .tasa, "general", .puntosBase, (some ⟨.eq, 9500, 1⟩), (some ⟨.eq, 9500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-hidrocarburos:art-31:003", "art-31", .tasa, "general", .puntosBase, (some ⟨.eq, 9000, 1⟩), (some ⟨.eq, 9000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-hidrocarburos:art-31:004", "art-31", .tasa, "general", .puntosBase, (some ⟨.eq, 7500, 1⟩), (some ⟨.eq, 7500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-hidrocarburos:art-31:005", "art-31", .plazo, "persona_natural", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-hidrocarburos:art-31:006", "art-31", .tasa, "persona_natural", .puntosBase, (some ⟨.eq, 9500, 1⟩), (some ⟨.eq, 9500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-hidrocarburos:art-31:007", "art-31", .plazo, "trabajador", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-hidrocarburos:art-31:008", "art-31", .tasa, "trabajador", .puntosBase, (some ⟨.ge, 9000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-hidrocarburos:art-31:009", "art-31", .tasa, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-hidrocarburos:art-31:010", "art-31", .plazo, "militar_policial", .anios, none, (some ⟨.le, 3, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-hidrocarburos:art-31:011", "art-31", .plazo, "general", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-hidrocarburos:art-31:012", "art-31", .plazo, "administracion", .anios, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-hidrocarburos:art-31:013", "art-31", .tasa, "general", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-hidrocarburos:art-45:001", "art-45", .plazo, "administracion", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-hidrocarburos:art-45:002", "art-45", .umbral, "administracion", .otra, (some ⟨.ge, 50, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-hidrocarburos:art-46:001", "art-46", .umbral, "administracion", .otra, (some ⟨.ge, 10, 1⟩), none, false, false, "no menor"⟩,
      ⟨"ley-de-hidrocarburos:art-47:001", "art-47", .plazo, "administracion", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-hidrocarburos:art-47:002", "art-47", .umbral, "administracion", .otra, (some ⟨.ge, 150, 1⟩), none, false, false, "no menos de"⟩,
      ⟨"ley-de-hidrocarburos:art-48:001", "art-48", .umbral, "administracion", .otra, (some ⟨.ge, 50, 1⟩), none, false, false, "no menor"⟩,
      ⟨"ley-de-hidrocarburos:art-48:002", "art-48", .plazo, "administracion", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-hidrocarburos:art-48:003", "art-48", .umbral, "administracion", .otra, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-hidrocarburos:art-49:001", "art-49", .tasa, "general", .puntosBase, (some ⟨.ge, 1400, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-hidrocarburos:art-49:002", "art-49", .tasa, "general", .puntosBase, (some ⟨.ge, 1600, 1⟩), none, false, false, "al menos"⟩,
      ⟨"ley-de-hidrocarburos:art-52:001", "art-52", .plazo, "administracion", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-hidrocarburos:art-52:002", "art-52", .umbral, "administracion", .centavosUsd, (some ⟨.eq, 2400000, 1⟩), (some ⟨.eq, 2400000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-hidrocarburos:art-52:003", "art-52", .umbral, "administracion", .centavosUsd, (some ⟨.eq, 6000000, 1⟩), (some ⟨.eq, 6000000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-hidrocarburos:art-53:001", "art-53", .umbral, "general", .otra, (some ⟨.ge, 200, 1⟩), none, false, false, "no inferior"⟩,
      ⟨"ley-de-hidrocarburos:art-53:002", "art-53", .plazo, "general", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-de-hidrocarburos:art-54:001", "art-54", .tasa, "administracion", .puntosBase, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-hidrocarburos:art-56:001", "art-56", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-hidrocarburos:art-64:001", "art-64", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-hidrocarburos:art-66:001", "art-66", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-hidrocarburos:art-68:001", "art-68", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-hidrocarburos:art-74:001", "art-74", .plazo, "general", .dias, (some ⟨.gt, 60, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-de-hidrocarburos:art-74:004", "art-74", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-de-hidrocarburos:art-76:001", "art-76", .plazo, "administracion", .dias, (some ⟨.ge, 30, 1⟩), (some ⟨.le, 60, 1⟩), false, false, "no menor"⟩,
      ⟨"ley-de-hidrocarburos:art-78-innum-3:001", "art-78-innum-3", .sancion, "trabajador", .sbu, (some ⟨.ge, 1500, 1⟩), (some ⟨.le, 2500, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-hidrocarburos:art-78-innum-3:002", "art-78-innum-3", .sancion, "trabajador", .sbu, (some ⟨.ge, 2500, 1⟩), (some ⟨.le, 5000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-hidrocarburos:art-78-innum-5:001", "art-78-innum-5", .plazo, "general", .diasHabiles, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-hidrocarburos:art-78-innum-5:002", "art-78-innum-5", .plazo, "general", .diasHabiles, none, (some ⟨.le, 10, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-hidrocarburos:art-78-innum-6:001", "art-78-innum-6", .plazo, "administracion", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-hidrocarburos:art-79:001", "art-79", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-hidrocarburos:art-80:001", "art-80", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-hidrocarburos:art-85:001", "art-85", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-hidrocarburos:art-87:001", "art-87", .plazo, "administracion", .anios, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-hidrocarburos:art-87:002", "art-87", .plazo, "general", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-hidrocarburos:art-87:003", "art-87", .tasa, "general", .puntosBase, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-hidrocarburos:art-89:001", "art-89", .plazo, "general", .anios, none, (some ⟨.le, 5, 1⟩), false, true, "hasta"⟩,
      ⟨"ley-de-hidrocarburos:art-91:001", "art-91", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-hidrocarburos:art-93-a:001", "art-93-a", .tasa, "administracion", .puntosBase, (some ⟨.eq, 1250, 1⟩), (some ⟨.eq, 1250, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-hidrocarburos:art-93-innum-3:001", "art-93-innum-3", .plazo, "administracion", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-hidrocarburos:art-94:001", "art-94", .tasa, "trabajador", .puntosBase, (some ⟨.eq, 300, 1⟩), (some ⟨.eq, 300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-hidrocarburos:art-94:002", "art-94", .tasa, "trabajador", .puntosBase, (some ⟨.eq, 1200, 1⟩), (some ⟨.eq, 1200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-hidrocarburos:art-94:003", "art-94", .tasa, "general", .puntosBase, (some ⟨.eq, 1200, 1⟩), (some ⟨.eq, 1200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-hidrocarburos:disposicion-general-cuarta:001", "disposicion-general-cuarta", .tasa, "general", .puntosBase, (some ⟨.eq, 2500, 1⟩), (some ⟨.eq, 2500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-hidrocarburos:disposicion-general-cuarta:002", "disposicion-general-cuarta", .plazo, "general", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-de-hidrocarburos:disposicion-general-sexta:001", "disposicion-general-sexta", .sancion, "trabajador", .sbu, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_la_biblioteca_ecuatoriana_aurelio_espinosa_polit : ModeloNorma :=
  { slug := "ley-de-la-biblioteca-ecuatoriana-aurelio-espinosa-polit"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 5
    totalUnidadesVigentes := 5
    articulosEjecutables := ["art-2", "art-4"]
    articulosL4 := ["art-1", "art-3"]
    articulosEstructurales := ["art-5"]
    reglas := [
      ⟨"ley-de-la-biblioteca-ecuatoriana-aurelio-espinosa-polit:art-2:001", "art-2", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-la-biblioteca-ecuatoriana-aurelio-espinosa-polit:art-4:001", "art-4", .umbral, "administracion", .otra, (some ⟨.ge, 1500, 1⟩), none, false, false, "no inferior"⟩
    ]
  }

def modelo_ley_de_la_bienal_internacional_de_pintura : ModeloNorma :=
  { slug := "ley-de-la-bienal-internacional-de-pintura"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 4
    totalUnidadesVigentes := 4
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3"]
    articulosEstructurales := ["art-4"]
    reglas := []
  }

def modelo_ley_de_la_cartografia_nacional : ModeloNorma :=
  { slug := "ley-de-la-cartografia-nacional"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 36
    totalUnidadesVigentes := 36
    articulosEjecutables := ["art-15", "art-21", "art-22", "art-24", "art-27", "art-29", "art-30", "art-33"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10", "art-11", "art-12", "art-13", "art-14", "art-16", "art-17", "art-18", "art-19", "art-20", "art-23", "art-25", "art-26", "art-28", "art-31", "art-32", "art-34"]
    articulosEstructurales := ["art-35", "art-36"]
    reglas := [
      ⟨"ley-de-la-cartografia-nacional:art-15:001", "art-15", .obligacion, "militar_policial", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-la-cartografia-nacional:art-21:001", "art-21", .obligacion, "militar_policial", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-la-cartografia-nacional:art-22:001", "art-22", .obligacion, "militar_policial", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-la-cartografia-nacional:art-24:001", "art-24", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-la-cartografia-nacional:art-27:001", "art-27", .plazo, "militar_policial", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-la-cartografia-nacional:art-29:001", "art-29", .sancion, "general", .otra, (some ⟨.ge, 10000, 1⟩), (some ⟨.le, 200000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-la-cartografia-nacional:art-30:001", "art-30", .sancion, "general", .dias, (some ⟨.ge, 30, 1⟩), none, false, false, "desde_pena"⟩,
      ⟨"ley-de-la-cartografia-nacional:art-30:002", "art-30", .sancion, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-la-cartografia-nacional:art-30:003", "art-30", .tasa, "general", .puntosBase, (some ⟨.eq, 2500, 1⟩), (some ⟨.eq, 2500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-la-cartografia-nacional:art-33:001", "art-33", .plazo, "militar_policial", .diasHabiles, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_maternidad_gratuita_y_atencion_a_la_infancia : ModeloNorma :=
  { slug := "ley-de-maternidad-gratuita-y-atencion-a-la-infancia"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 14
    totalUnidadesVigentes := 13
    articulosEjecutables := ["art-1", "art-2", "art-4"]
    articulosL4 := ["art-3", "art-6", "art-7", "art-9", "art-10", "art-11", "art-12"]
    articulosEstructurales := ["art-8", "disposicion-derogatoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-maternidad-gratuita-y-atencion-a-la-infancia:art-1:001", "art-1", .umbral, "administracion", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "no menor"⟩,
      ⟨"ley-de-maternidad-gratuita-y-atencion-a-la-infancia:art-2:001", "art-2", .umbral, "general", .anios, none, (some ⟨.lt, 5, 1⟩), false, false, "menor"⟩,
      ⟨"ley-de-maternidad-gratuita-y-atencion-a-la-infancia:art-2:002", "art-2", .umbral, "administracion", .anios, none, (some ⟨.lt, 5, 1⟩), false, false, "menor"⟩,
      ⟨"ley-de-maternidad-gratuita-y-atencion-a-la-infancia:art-2:003", "art-2", .umbral, "administracion", .anios, none, (some ⟨.lt, 5, 1⟩), false, false, "menor"⟩,
      ⟨"ley-de-maternidad-gratuita-y-atencion-a-la-infancia:art-4:001", "art-4", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩
    ]
  }

def modelo_ley_de_mineria : ModeloNorma :=
  { slug := "ley-de-mineria"
    area := .a6SectorialEconomicoSocial
    totalUnidadesCorpus := 197
    totalUnidadesVigentes := 195
    articulosEjecutables := ["art-10", "art-12", "art-20", "art-24", "art-25", "art-26", "art-28", "art-29", "art-30", "art-31", "art-33", "art-34", "art-36", "art-37", "art-38", "art-39", "art-40", "art-41", "art-42", "art-45", "art-51", "art-53", "art-57", "art-61", "art-62", "art-64", "art-65", "art-67", "art-68", "art-69", "art-70", "art-72", "art-74", "art-75", "art-76", "art-78", "art-79", "art-81", "art-82", "art-83", "art-85", "art-86-innum-1", "art-87", "art-88", "art-89", "art-90", "art-92", "art-93", "art-95", "art-97", "art-98", "art-100", "art-101", "art-108", "art-115", "art-116", "art-117", "art-118", "art-124", "art-126", "art-127-innum-1", "art-128", "art-129", "art-130-innum-2", "art-133-innum-2", "art-134", "art-138-innum-2", "art-141", "art-142", "art-143", "art-144", "art-145", "art-150", "art-157", "disposicion-general-primera", "disposicion-general-segunda", "disposicion-transitoria-primera", "disposicion-transitoria-tercera", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-octava-2", "disposicion-transitoria-decima"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-8", "art-11", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19", "art-21", "art-22", "art-23", "art-27", "art-43", "art-44", "art-46", "art-47", "art-48", "art-49", "art-50", "art-52", "art-54", "art-55", "art-56", "art-57-innum-1", "art-58", "art-59", "art-60", "art-63", "art-66", "art-66-2", "art-66-3", "art-71", "art-73", "art-77", "art-80", "art-84", "art-86", "art-91", "art-94", "art-96", "art-99", "art-102", "art-103", "art-104", "art-105", "art-106", "art-107", "art-109", "art-110", "art-111", "art-112", "art-113", "art-114", "art-117-innum-1", "art-119", "art-120", "art-121", "art-122", "art-123", "art-125", "art-127", "art-130", "art-130-innum-1", "art-131", "art-132", "art-133", "art-133-innum-1", "art-133-innum-3", "art-133-innum-4", "art-134-innum-1", "art-134-innum-2", "art-135", "art-136", "art-137", "art-138", "art-138-innum-1", "art-139", "art-140", "art-146", "art-147", "art-148", "art-149", "art-151", "art-152", "art-153", "art-154", "art-155", "art-156", "art-158", "disposicion-general-tercera", "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-sexta", "disposicion-general-octava", "disposicion-general-novena"]
    articulosEstructurales := ["art-7", "art-9", "art-32", "art-35", "art-66-1", "disposicion-transitoria-segunda", "disposicion-transitoria-novena", "disposicion-final-primera", "disposicion-final-segunda"]
    reglas := [
      ⟨"ley-de-mineria:art-10:001", "art-10", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-mineria:art-12:001", "art-12", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-mineria:art-20:001", "art-20", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-mineria:art-24:001", "art-24", .plazo, "general", .anios, none, (some ⟨.le, 4, 1⟩), false, false, "no superior"⟩,
      ⟨"ley-de-mineria:art-24:002", "art-24", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-24:003", "art-24", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-25:001", "art-25", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-mineria:art-26:001", "art-26", .plazo, "general", .diasHabiles, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-28:001", "art-28", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-mineria:art-29:001", "art-29", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-mineria:art-30:001", "art-30", .plazo, "administracion", .anios, (some ⟨.ge, 2, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"ley-de-mineria:art-31:001", "art-31", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-mineria:art-33:001", "art-33", .umbral, "general", .sbu, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-34:001", "art-34", .umbral, "general", .sbu, (some ⟨.eq, 5, 2⟩), (some ⟨.eq, 5, 2⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-34:002", "art-34", .umbral, "general", .sbu, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-34:003", "art-34", .umbral, "general", .sbu, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-34:004", "art-34", .plazo, "general", .diasHabiles, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-mineria:art-34:005", "art-34", .umbral, "general", .sbu, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-36:001", "art-36", .plazo, "administracion", .anios, none, (some ⟨.le, 25, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-mineria:art-36:002", "art-36", .plazo, "administracion", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-mineria:art-36:003", "art-36", .plazo, "administracion", .anios, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-37:001", "art-37", .plazo, "general", .anios, none, (some ⟨.le, 15, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-de-mineria:art-37:002", "art-37", .plazo, "general", .anios, none, (some ⟨.le, 4, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-mineria:art-37:003", "art-37", .plazo, "general", .anios, none, (some ⟨.le, 11, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-mineria:art-38:001", "art-38", .tasa, "general", .puntosBase, (some ⟨.eq, 8000, 1⟩), (some ⟨.eq, 8000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-39:001", "art-39", .plazo, "administracion", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-39:002", "art-39", .plazo, "administracion", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-39:003", "art-39", .plazo, "administracion", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-39:004", "art-39", .plazo, "administracion", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "no más de"⟩,
      ⟨"ley-de-mineria:art-39:005", "art-39", .umbral, "administracion", .sbu, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-40:001", "art-40", .tasa, "juez", .puntosBase, (some ⟨.eq, 300, 1⟩), (some ⟨.eq, 300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-40:002", "art-40", .tasa, "administracion", .puntosBase, (some ⟨.eq, 4500, 1⟩), (some ⟨.eq, 4500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-40:003", "art-40", .tasa, "administracion", .puntosBase, (some ⟨.eq, 3500, 1⟩), (some ⟨.eq, 3500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-40:004", "art-40", .tasa, "administracion", .puntosBase, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-40:005", "art-40", .tasa, "administracion", .puntosBase, (some ⟨.eq, 4500, 1⟩), (some ⟨.eq, 4500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-40:006", "art-40", .tasa, "administracion", .puntosBase, (some ⟨.eq, 3500, 1⟩), (some ⟨.eq, 3500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-40:007", "art-40", .tasa, "administracion", .puntosBase, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-40:008", "art-40", .tasa, "general", .puntosBase, (some ⟨.eq, 300, 1⟩), (some ⟨.eq, 300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-41:001", "art-41", .plazo, "administracion", .meses, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-42:001", "art-42", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-mineria:art-45:001", "art-45", .tasa, "general", .puntosBase, (some ⟨.eq, 300, 1⟩), (some ⟨.eq, 300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-51:001", "art-51", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-53:001", "art-53", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-mineria:art-57:001", "art-57", .sancion, "administracion", .sbu, (some ⟨.ge, 20000, 1⟩), (some ⟨.le, 50000, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-mineria:art-57:002", "art-57", .plazo, "administracion", .diasHabiles, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-61:001", "art-61", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-mineria:art-62:001", "art-62", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-mineria:art-64:001", "art-64", .plazo, "administracion", .dias, none, (some ⟨.le, 3, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-de-mineria:art-65:001", "art-65", .sancion, "administracion", .sbu, (some ⟨.eq, 20000, 1⟩), (some ⟨.eq, 20000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-67:001", "art-67", .tasa, "trabajador", .puntosBase, (some ⟨.eq, 300, 1⟩), (some ⟨.eq, 300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-67:002", "art-67", .tasa, "trabajador", .puntosBase, (some ⟨.eq, 1200, 1⟩), (some ⟨.eq, 1200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-67:003", "art-67", .tasa, "trabajador", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-67:004", "art-67", .tasa, "trabajador", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-67:005", "art-67", .tasa, "general", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-68:001", "art-68", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-mineria:art-69:001", "art-69", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-mineria:art-70:001", "art-70", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-mineria:art-72:001", "art-72", .sancion, "administracion", .sbu, (some ⟨.eq, 10000, 1⟩), (some ⟨.eq, 10000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-74:001", "art-74", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-mineria:art-75:001", "art-75", .tasa, "persona_natural", .puntosBase, (some ⟨.ge, 8000, 1⟩), none, false, true, "no menor"⟩,
      ⟨"ley-de-mineria:art-76:001", "art-76", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-mineria:art-78:001", "art-78", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-mineria:art-79:001", "art-79", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-mineria:art-81:001", "art-81", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-mineria:art-82:001", "art-82", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-mineria:art-83:001", "art-83", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-mineria:art-85:001", "art-85", .plazo, "general", .anios, none, (some ⟨.le, 2, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-de-mineria:art-86-innum-1:001", "art-86-innum-1", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-mineria:art-87:001", "art-87", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-mineria:art-88:001", "art-88", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-mineria:art-89:001", "art-89", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-mineria:art-90:001", "art-90", .obligacion, "persona_natural", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-mineria:art-92:001", "art-92", .tasa, "administracion", .puntosBase, (some ⟨.eq, 200, 1⟩), (some ⟨.eq, 200, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-93:001", "art-93", .tasa, "administracion", .puntosBase, (some ⟨.ge, 300, 1⟩), (some ⟨.le, 800, 1⟩), false, false, "rango"⟩,
      ⟨"ley-de-mineria:art-93:002", "art-93", .tasa, "general", .puntosBase, (some ⟨.eq, 6000, 1⟩), (some ⟨.eq, 6000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-93:003", "art-93", .tasa, "administracion", .puntosBase, (some ⟨.eq, 4500, 1⟩), (some ⟨.eq, 4500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-93:004", "art-93", .tasa, "administracion", .puntosBase, (some ⟨.eq, 3500, 1⟩), (some ⟨.eq, 3500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-93:005", "art-93", .tasa, "administracion", .puntosBase, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-93:006", "art-93", .tasa, "administracion", .puntosBase, (some ⟨.eq, 4500, 1⟩), (some ⟨.eq, 4500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-93:007", "art-93", .tasa, "administracion", .puntosBase, (some ⟨.eq, 3500, 1⟩), (some ⟨.eq, 3500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-93:008", "art-93", .tasa, "administracion", .puntosBase, (some ⟨.eq, 2000, 1⟩), (some ⟨.eq, 2000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-93:009", "art-93", .tasa, "general", .puntosBase, (some ⟨.eq, 6000, 1⟩), (some ⟨.eq, 6000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-93:010", "art-93", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-93:011", "art-93", .plazo, "administracion", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-de-mineria:art-93:012", "art-93", .tasa, "general", .puntosBase, (some ⟨.eq, 300, 1⟩), (some ⟨.eq, 300, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-95:001", "art-95", .plazo, "general", .horas, none, (some ⟨.le, 48, 1⟩), false, false, "como máximo"⟩,
      ⟨"ley-de-mineria:art-97:001", "art-97", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"ley-de-mineria:art-98:001", "art-98", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-mineria:art-100:001", "art-100", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-mineria:art-101:001", "art-101", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-mineria:art-108:001", "art-108", .plazo, "administracion", .diasHabiles, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-108:002", "art-108", .plazo, "general", .diasHabiles, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-115:001", "art-115", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-mineria:art-116:001", "art-116", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-mineria:art-117:001", "art-117", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-mineria:art-118:001", "art-118", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-124:001", "art-124", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-mineria:art-126:001", "art-126", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-mineria:art-127-innum-1:001", "art-127-innum-1", .tasa, "general", .puntosBase, (some ⟨.gt, 1000, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-de-mineria:art-127-innum-1:002", "art-127-innum-1", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-mineria:art-127-innum-1:003", "art-127-innum-1", .tasa, "administracion", .puntosBase, (some ⟨.gt, 1000, 1⟩), none, false, false, "más de"⟩,
      ⟨"ley-de-mineria:art-128:001", "art-128", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-mineria:art-129:001", "art-129", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-mineria:art-130-innum-2:001", "art-130-innum-2", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-mineria:art-133-innum-2:001", "art-133-innum-2", .tasa, "trabajador", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-133-innum-2:002", "art-133-innum-2", .tasa, "trabajador", .puntosBase, (some ⟨.eq, 1000, 1⟩), (some ⟨.eq, 1000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-134:001", "art-134", .plazo, "administracion", .anios, none, (some ⟨.le, 10, 1⟩), false, false, "hasta"⟩,
      ⟨"ley-de-mineria:art-138-innum-2:001", "art-138-innum-2", .plazo, "general", .dias, none, (some ⟨.le, 90, 1⟩), false, false, "limitado a"⟩,
      ⟨"ley-de-mineria:art-141:001", "art-141", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-mineria:art-142:001", "art-142", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-mineria:art-143:001", "art-143", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-mineria:art-144:001", "art-144", .sancion, "general", .sbu, (some ⟨.eq, 20000, 1⟩), (some ⟨.eq, 20000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:art-145:001", "art-145", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-mineria:art-150:001", "art-150", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 30, 1⟩), false, false, "no mayor de"⟩,
      ⟨"ley-de-mineria:art-157:001", "art-157", .plazo, "administracion", .diasHabiles, none, (some ⟨.le, 5, 1⟩), false, true, "dentro de"⟩,
      ⟨"ley-de-mineria:disposicion-general-primera:001", "disposicion-general-primera", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"ley-de-mineria:disposicion-general-segunda:001", "disposicion-general-segunda", .sancion, "administracion", .sbu, none, (some ⟨.le, 50000, 1⟩), false, false, "no superior"⟩,
      ⟨"ley-de-mineria:disposicion-general-segunda:002", "disposicion-general-segunda", .tasa, "administracion", .puntosBase, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:disposicion-transitoria-primera:002", "disposicion-transitoria-primera", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "administracion", .diasHabiles, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:disposicion-transitoria-quinta:001", "disposicion-transitoria-quinta", .plazo, "administracion", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:disposicion-transitoria-sexta:001", "disposicion-transitoria-sexta", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:disposicion-transitoria-septima:001", "disposicion-transitoria-septima", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:disposicion-transitoria-octava:001", "disposicion-transitoria-octava", .plazo, "general", .meses, none, (some ⟨.le, 3, 1⟩), false, true, "como máximo"⟩,
      ⟨"ley-de-mineria:disposicion-transitoria-octava-2:001", "disposicion-transitoria-octava-2", .plazo, "administracion", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-mineria:disposicion-transitoria-octava-2:002", "disposicion-transitoria-octava-2", .plazo, "administracion", .anios, (some ⟨.ge, 2, 1⟩), none, false, false, "antes del acto"⟩,
      ⟨"ley-de-mineria:disposicion-transitoria-decima:001", "disposicion-transitoria-decima", .plazo, "administracion", .diasHabiles, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelosShard01 : List ModeloNorma := [
  modelo_codigo_organico_del_ambiente,
  modelo_declarase_obligatoria_para_todo_el_pais_la_yodizacion_de_la_sal_p,
  modelo_ley_constitutiva_de_la_direccion_de_industria_aeronautica_de_la_f,
  modelo_ley_constitutiva_del_instituto_nacional_de_investigaciones_agrope,
  modelo_ley_de_aprovisionamiento_y_utilizacion_de_sangre_y_sus_derivados,
  modelo_ley_de_creacion_de_la_casa_de_montalvo,
  modelo_ley_de_creacion_de_la_universidad_bolivariana_del_ecuador,
  modelo_ley_de_creacion_de_la_universidad_de_investigacion_de_tecnologia,
  modelo_ley_de_creacion_de_la_universidad_de_las_artes,
  modelo_ley_de_creacion_de_la_universidad_de_seguridad_ciudadana_y_cienci,
  modelo_ley_de_creacion_de_la_universidad_del_rio_udr,
  modelo_ley_de_creacion_de_la_universidad_estatal_amazonica,
  modelo_ley_de_creacion_de_la_universidad_intercultural_de_las_nacionalid,
  modelo_ley_de_creacion_de_la_universidad_nacional_de_educacion_unae,
  modelo_ley_de_creacion_de_la_universidad_publica_de_santo_domingo_de_los,
  modelo_ley_de_creacion_de_la_universidad_regional_amazonica_ikiam,
  modelo_ley_de_creacion_del_comite_interinstitucional_de_lucha_antituberc,
  modelo_ley_de_creacion_del_instituto_ecuatoriano_forestal_y_de_areas_nat,
  modelo_ley_de_derechos_y_amparo_al_paciente,
  modelo_ley_de_desarrollo_de_puerto_bolivar,
  modelo_ley_de_desarrollo_del_puerto_de_manta,
  modelo_ley_de_donantes_voluntarios_de_sangre,
  modelo_ley_de_fomento_apoyo_y_proteccion_a_la_lactancia_materna,
  modelo_ley_de_fomento_de_energias_no_convencionales,
  modelo_ley_de_fomento_del_libro,
  modelo_ley_de_forestacion_y_reforestacion_de_la_provincia_de_loja,
  modelo_ley_de_fortalecimiento_y_desarrollo_del_transporte_acuatico_y_act,
  modelo_ley_de_hidrocarburos,
  modelo_ley_de_la_biblioteca_ecuatoriana_aurelio_espinosa_polit,
  modelo_ley_de_la_bienal_internacional_de_pintura,
  modelo_ley_de_la_cartografia_nacional,
  modelo_ley_de_maternidad_gratuita_y_atencion_a_la_infancia,
  modelo_ley_de_mineria
]

noncomputable def shard01FielAlCorpus : Bool :=
  modeloFielAlCorpus modelo_codigo_organico_del_ambiente LeyesEc.Corpus.«codigo-organico-del-ambiente» &&
  modeloFielAlCorpus modelo_declarase_obligatoria_para_todo_el_pais_la_yodizacion_de_la_sal_p LeyesEc.Corpus.«declarase-obligatoria-para-todo-el-pais-la-yodizacion-de-la-sal-p» &&
  modeloFielAlCorpus modelo_ley_constitutiva_de_la_direccion_de_industria_aeronautica_de_la_f LeyesEc.Corpus.«ley-constitutiva-de-la-direccion-de-industria-aeronautica-de-la-f» &&
  modeloFielAlCorpus modelo_ley_constitutiva_del_instituto_nacional_de_investigaciones_agrope LeyesEc.Corpus.«ley-constitutiva-del-instituto-nacional-de-investigaciones-agrope» &&
  modeloFielAlCorpus modelo_ley_de_aprovisionamiento_y_utilizacion_de_sangre_y_sus_derivados LeyesEc.Corpus.«ley-de-aprovisionamiento-y-utilizacion-de-sangre-y-sus-derivados» &&
  modeloFielAlCorpus modelo_ley_de_creacion_de_la_casa_de_montalvo LeyesEc.Corpus.«ley-de-creacion-de-la-casa-de-montalvo» &&
  modeloFielAlCorpus modelo_ley_de_creacion_de_la_universidad_bolivariana_del_ecuador LeyesEc.Corpus.«ley-de-creacion-de-la-universidad-bolivariana-del-ecuador» &&
  modeloFielAlCorpus modelo_ley_de_creacion_de_la_universidad_de_investigacion_de_tecnologia LeyesEc.Corpus.«ley-de-creacion-de-la-universidad-de-investigacion-de-tecnologia» &&
  modeloFielAlCorpus modelo_ley_de_creacion_de_la_universidad_de_las_artes LeyesEc.Corpus.«ley-de-creacion-de-la-universidad-de-las-artes» &&
  modeloFielAlCorpus modelo_ley_de_creacion_de_la_universidad_de_seguridad_ciudadana_y_cienci LeyesEc.Corpus.«ley-de-creacion-de-la-universidad-de-seguridad-ciudadana-y-cienci» &&
  modeloFielAlCorpus modelo_ley_de_creacion_de_la_universidad_del_rio_udr LeyesEc.Corpus.«ley-de-creacion-de-la-universidad-del-rio-udr» &&
  modeloFielAlCorpus modelo_ley_de_creacion_de_la_universidad_estatal_amazonica LeyesEc.Corpus.«ley-de-creacion-de-la-universidad-estatal-amazonica» &&
  modeloFielAlCorpus modelo_ley_de_creacion_de_la_universidad_intercultural_de_las_nacionalid LeyesEc.Corpus.«ley-de-creacion-de-la-universidad-intercultural-de-las-nacionalid» &&
  modeloFielAlCorpus modelo_ley_de_creacion_de_la_universidad_nacional_de_educacion_unae LeyesEc.Corpus.«ley-de-creacion-de-la-universidad-nacional-de-educacion-unae» &&
  modeloFielAlCorpus modelo_ley_de_creacion_de_la_universidad_publica_de_santo_domingo_de_los LeyesEc.Corpus.«ley-de-creacion-de-la-universidad-publica-de-santo-domingo-de-los» &&
  modeloFielAlCorpus modelo_ley_de_creacion_de_la_universidad_regional_amazonica_ikiam LeyesEc.Corpus.«ley-de-creacion-de-la-universidad-regional-amazonica-ikiam» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_comite_interinstitucional_de_lucha_antituberc LeyesEc.Corpus.«ley-de-creacion-del-comite-interinstitucional-de-lucha-antituberc» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_instituto_ecuatoriano_forestal_y_de_areas_nat LeyesEc.Corpus.«ley-de-creacion-del-instituto-ecuatoriano-forestal-y-de-areas-nat» &&
  modeloFielAlCorpus modelo_ley_de_derechos_y_amparo_al_paciente LeyesEc.Corpus.«ley-de-derechos-y-amparo-al-paciente» &&
  modeloFielAlCorpus modelo_ley_de_desarrollo_de_puerto_bolivar LeyesEc.Corpus.«ley-de-desarrollo-de-puerto-bolivar» &&
  modeloFielAlCorpus modelo_ley_de_desarrollo_del_puerto_de_manta LeyesEc.Corpus.«ley-de-desarrollo-del-puerto-de-manta» &&
  modeloFielAlCorpus modelo_ley_de_donantes_voluntarios_de_sangre LeyesEc.Corpus.«ley-de-donantes-voluntarios-de-sangre» &&
  modeloFielAlCorpus modelo_ley_de_fomento_apoyo_y_proteccion_a_la_lactancia_materna LeyesEc.Corpus.«ley-de-fomento-apoyo-y-proteccion-a-la-lactancia-materna» &&
  modeloFielAlCorpus modelo_ley_de_fomento_de_energias_no_convencionales LeyesEc.Corpus.«ley-de-fomento-de-energias-no-convencionales» &&
  modeloFielAlCorpus modelo_ley_de_fomento_del_libro LeyesEc.Corpus.«ley-de-fomento-del-libro» &&
  modeloFielAlCorpus modelo_ley_de_forestacion_y_reforestacion_de_la_provincia_de_loja LeyesEc.Corpus.«ley-de-forestacion-y-reforestacion-de-la-provincia-de-loja» &&
  modeloFielAlCorpus modelo_ley_de_fortalecimiento_y_desarrollo_del_transporte_acuatico_y_act LeyesEc.Corpus.«ley-de-fortalecimiento-y-desarrollo-del-transporte-acuatico-y-act» &&
  modeloFielAlCorpus modelo_ley_de_hidrocarburos LeyesEc.Corpus.«ley-de-hidrocarburos» &&
  modeloFielAlCorpus modelo_ley_de_la_biblioteca_ecuatoriana_aurelio_espinosa_polit LeyesEc.Corpus.«ley-de-la-biblioteca-ecuatoriana-aurelio-espinosa-polit» &&
  modeloFielAlCorpus modelo_ley_de_la_bienal_internacional_de_pintura LeyesEc.Corpus.«ley-de-la-bienal-internacional-de-pintura» &&
  modeloFielAlCorpus modelo_ley_de_la_cartografia_nacional LeyesEc.Corpus.«ley-de-la-cartografia-nacional» &&
  modeloFielAlCorpus modelo_ley_de_maternidad_gratuita_y_atencion_a_la_infancia LeyesEc.Corpus.«ley-de-maternidad-gratuita-y-atencion-a-la-infancia» &&
  modeloFielAlCorpus modelo_ley_de_mineria LeyesEc.Corpus.«ley-de-mineria»

theorem shard01_fiel_al_corpus :
    shard01FielAlCorpus = true := by
  decide +kernel

end LeyesEc.Ejecutable.A6.Normas01
