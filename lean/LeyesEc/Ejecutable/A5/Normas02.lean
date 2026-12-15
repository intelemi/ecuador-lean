-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Corpus.C05
import LeyesEc.Corpus.C06
import LeyesEc.Corpus.C07

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Ejecutable.A5.Normas02

open LeyesEc.Ejecutable

def modelo_constitucion_de_la_republica_del_ecuador : ModeloNorma :=
  { slug := "constitucion-de-la-republica-del-ecuador"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 507
    totalUnidadesVigentes := 507
    articulosEjecutables := ["art-5", "art-11", "art-15", "art-19", "art-36", "art-42", "art-46", "art-53", "art-57", "art-62", "art-63", "art-66", "art-73", "art-76", "art-77", "art-84", "art-85", "art-89", "art-90", "art-91", "art-92", "art-96", "art-103", "art-104", "art-105", "art-106", "art-109", "art-110", "art-112", "art-113", "art-114", "art-115", "art-117", "art-118", "art-119", "art-120", "art-121", "art-123", "art-124", "art-128", "art-129", "art-130", "art-131", "art-134", "art-136", "art-137", "art-138", "art-139", "art-140", "art-142", "art-143", "art-144", "art-145", "art-146", "art-148", "art-150", "art-152", "art-153", "art-158", "art-161", "art-164", "art-166", "art-174", "art-176", "art-179", "art-180", "art-182", "art-183", "art-185", "art-189", "art-192", "art-193", "art-196", "art-200", "art-205", "art-207", "art-218", "art-220", "art-230", "art-232", "art-235", "art-236", "art-244", "art-245", "art-247", "art-249", "art-251", "art-257", "art-269", "art-271", "art-281", "art-282", "art-290", "art-295", "art-298", "art-299", "art-308", "art-312", "art-313", "art-318", "art-321", "art-322", "art-323", "art-326", "art-327", "art-328", "art-329", "art-330", "art-331", "art-332", "art-355", "art-357", "art-366", "art-376", "art-381", "art-398", "art-401", "art-402", "art-407", "art-418", "art-424", "art-428", "art-431", "art-432", "art-433", "art-435", "art-441", "art-442", "art-444", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-novena", "disposicion-transitoria-decima", "disposicion-transitoria-duodecima", "disposicion-transitoria-decimosexta", "disposicion-transitoria-decimoseptima", "disposicion-transitoria-decimonovena", "disposicion-transitoria-vigesima", "disposicion-transitoria-vigesimoprimera", "disposicion-transitoria-vigesimosegunda", "disposicion-transitoria-vigesimotercera", "disposicion-transitoria-vigesimocuarta", "disposicion-transitoria-vigesimosexta", "disposicion-transitoria-vigesimoseptima", "disposicion-transitoria-vigesimonovena", "disposicion-transitoria-trigesima", "disposicion-general-tercera", "regimen-de-transicion--art-3", "regimen-de-transicion--art-4", "regimen-de-transicion--art-6", "regimen-de-transicion--art-9", "regimen-de-transicion--art-12", "regimen-de-transicion--art-14", "regimen-de-transicion--art-17", "regimen-de-transicion--art-20", "regimen-de-transicion--art-21", "regimen-de-transicion--art-23", "regimen-de-transicion--art-29"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-6", "art-7", "art-8", "art-9", "art-10", "art-12", "art-13", "art-14", "art-16", "art-17", "art-18", "art-20", "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-30", "art-31", "art-32", "art-33", "art-34", "art-35", "art-37", "art-38", "art-39", "art-40", "art-41", "art-43", "art-44", "art-45", "art-47", "art-48", "art-49", "art-50", "art-51", "art-52", "art-54", "art-55", "art-56", "art-58", "art-59", "art-60", "art-61", "art-64", "art-65", "art-67", "art-68", "art-69", "art-70", "art-71", "art-72", "art-74", "art-75", "art-78", "art-79", "art-80", "art-81", "art-82", "art-83", "art-87", "art-88", "art-93", "art-94", "art-95", "art-97", "art-98", "art-99", "art-100", "art-101", "art-102", "art-107", "art-108", "art-111", "art-116", "art-122", "art-125", "art-126", "art-127", "art-132", "art-133", "art-135", "art-141", "art-149", "art-151", "art-154", "art-155", "art-156", "art-157", "art-159", "art-160", "art-162", "art-163", "art-165", "art-167", "art-168", "art-169", "art-170", "art-171", "art-172", "art-173", "art-175", "art-177", "art-178", "art-181", "art-184", "art-186", "art-187", "art-188", "art-190", "art-191", "art-194", "art-195", "art-197", "art-198", "art-199", "art-201", "art-202", "art-203", "art-204", "art-206", "art-208", "art-209", "art-210", "art-211", "art-212", "art-213", "art-214", "art-215", "art-216", "art-217", "art-219", "art-221", "art-222", "art-223", "art-224", "art-225", "art-226", "art-227", "art-228", "art-229", "art-231", "art-233", "art-234", "art-237", "art-238", "art-239", "art-240", "art-241", "art-242", "art-243", "art-246", "art-248", "art-250", "art-252", "art-253", "art-254", "art-255", "art-256", "art-258", "art-259", "art-260", "art-261", "art-262", "art-263", "art-264", "art-265", "art-266", "art-267", "art-268", "art-270", "art-272", "art-273", "art-274", "art-275", "art-276", "art-277", "art-278", "art-279", "art-280", "art-283", "art-284", "art-285", "art-286", "art-287", "art-288", "art-289", "art-291", "art-292", "art-293", "art-294", "art-296", "art-297", "art-300", "art-301", "art-302", "art-303", "art-304", "art-305", "art-306", "art-307", "art-309", "art-310", "art-311", "art-314", "art-315", "art-316", "art-317", "art-319", "art-320", "art-324", "art-325", "art-333", "art-334", "art-335", "art-336", "art-337", "art-338", "art-339", "art-340", "art-341", "art-342", "art-343", "art-345", "art-346", "art-347", "art-348", "art-349", "art-350", "art-351", "art-352", "art-353", "art-354", "art-356", "art-358", "art-359", "art-360", "art-362", "art-363", "art-364", "art-365", "art-367", "art-368", "art-369", "art-370", "art-371", "art-372", "art-373", "art-374", "art-377", "art-379", "art-380", "art-382", "art-383", "art-384", "art-385", "art-386", "art-387", "art-388", "art-390", "art-391", "art-393", "art-394", "art-395", "art-396", "art-397", "art-399", "art-400", "art-403", "art-404", "art-405", "art-406", "art-408", "art-409", "art-410", "art-411", "art-412", "art-413", "art-414", "art-415", "art-416", "art-417", "art-419", "art-420", "art-421", "art-422", "art-423", "art-425", "art-426", "art-427", "art-429", "art-430", "art-434", "art-436", "art-437", "art-438", "art-439", "art-440", "art-443", "disposicion-general-primera", "disposicion-general-segunda", "regimen-de-transicion--art-1", "regimen-de-transicion--art-2", "regimen-de-transicion--art-5", "regimen-de-transicion--art-7", "regimen-de-transicion--art-8", "regimen-de-transicion--art-10", "regimen-de-transicion--art-11", "regimen-de-transicion--art-13", "regimen-de-transicion--art-15", "regimen-de-transicion--art-16", "regimen-de-transicion--art-18", "regimen-de-transicion--art-19", "regimen-de-transicion--art-22", "regimen-de-transicion--art-24", "regimen-de-transicion--art-25", "regimen-de-transicion--art-26", "regimen-de-transicion--art-27", "regimen-de-transicion--art-28", "regimen-de-transicion--art-30"]
    articulosEstructurales := ["art-86", "art-147", "art-344", "art-361", "art-375", "art-378", "art-389", "art-392", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-transitoria-undecima", "disposicion-transitoria-decimotercera", "disposicion-transitoria-decimocuarta", "disposicion-transitoria-decimoquinta", "disposicion-transitoria-vigesimoquinta", "disposicion-derogatoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"constitucion-de-la-republica-del-ecuador:art-5:001", "art-5", .prohibicion, "militar_policial", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-11:001", "art-11", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-15:001", "art-15", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-19:001", "art-19", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-36:001", "art-36", .umbral, "general", .anios, (some ⟨.ge, 65, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-42:001", "art-42", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-46:001", "art-46", .plazo, "general", .anios, none, (some ⟨.lt, 6, 1⟩), false, false, "menor"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-46:002", "art-46", .umbral, "general", .anios, none, (some ⟨.lt, 15, 1⟩), false, false, "menor"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-53:001", "art-53", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-57:001", "art-57", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-62:001", "art-62", .umbral, "general", .anios, (some ⟨.gt, 18, 1⟩), none, false, false, "mayor"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-62:002", "art-62", .umbral, "militar_policial", .anios, (some ⟨.ge, 16, 1⟩), (some ⟨.le, 18, 1⟩), false, false, "rango"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-62:003", "art-62", .umbral, "militar_policial", .anios, (some ⟨.gt, 65, 1⟩), none, false, false, "mayor"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-63:001", "art-63", .plazo, "general", .anios, (some ⟨.ge, 5, 1⟩), none, false, false, "al menos"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-66:001", "art-66", .prohibicion, "general", .otra, none, none, false, false, "prohibicion_expresa"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-73:001", "art-73", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-76:001", "art-76", .obligacion, "general", .otra, none, none, false, false, "mandato_obligatorio"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-77:001", "art-77", .plazo, "general", .horas, none, (some ⟨.le, 24, 1⟩), false, false, "no más de"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-77:002", "art-77", .sancion, "juez", .meses, none, (some ⟨.le, 6, 1⟩), false, false, "limitado a"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-77:003", "art-77", .sancion, "juez", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "limitado a"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-84:001", "art-84", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-85:001", "art-85", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-89:001", "art-89", .plazo, "juez", .horas, (some ⟨.eq, 24, 1⟩), (some ⟨.eq, 24, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-89:002", "art-89", .plazo, "juez", .horas, none, (some ⟨.le, 24, 1⟩), false, false, "dentro de"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-90:001", "art-90", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-91:001", "art-91", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-92:001", "art-92", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-96:001", "art-96", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-103:001", "art-103", .tasa, "general", .puntosBase, (some ⟨.ge, 25, 1⟩), none, false, false, "no inferior"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-103:002", "art-103", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-103:003", "art-103", .tasa, "general", .puntosBase, (some ⟨.ge, 100, 1⟩), none, false, false, "no inferior"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-103:004", "art-103", .plazo, "cne", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-103:005", "art-103", .tasa, "cne", .puntosBase, (some ⟨.eq, 800, 1⟩), (some ⟨.eq, 800, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-104:001", "art-104", .tasa, "general", .puntosBase, (some ⟨.ge, 7500, 1⟩), none, false, false, "fracción de votos"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-104:002", "art-104", .tasa, "general", .puntosBase, (some ⟨.ge, 500, 1⟩), none, false, false, "no inferior"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-104:003", "art-104", .tasa, "general", .puntosBase, (some ⟨.ge, 1000, 1⟩), none, false, false, "no inferior"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-104:004", "art-104", .tasa, "administracion", .puntosBase, (some ⟨.ge, 500, 1⟩), none, false, false, "no inferior"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-105:001", "art-105", .tasa, "general", .puntosBase, (some ⟨.ge, 1000, 1⟩), none, false, false, "no inferior"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-105:002", "art-105", .tasa, "general", .puntosBase, (some ⟨.ge, 1500, 1⟩), none, false, false, "no inferior"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-106:001", "art-106", .plazo, "cne", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-106:002", "art-106", .plazo, "cne", .dias, (some ⟨.eq, 60, 1⟩), (some ⟨.eq, 60, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-109:001", "art-109", .tasa, "general", .puntosBase, (some ⟨.ge, 5000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-109:002", "art-109", .tasa, "general", .puntosBase, (some ⟨.ge, 150, 1⟩), none, false, false, "no menor"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-109:003", "art-109", .tasa, "general", .puntosBase, (some ⟨.ge, 150, 1⟩), none, false, false, "no inferior"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-110:001", "art-110", .tasa, "general", .puntosBase, (some ⟨.ge, 500, 1⟩), none, false, true, "al menos"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-112:001", "art-112", .tasa, "general", .puntosBase, (some ⟨.ge, 150, 1⟩), none, false, false, "no inferior"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-113:001", "art-113", .plazo, "cne", .meses, (some ⟨.ge, 6, 1⟩), none, false, false, "antes del acto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-113:002", "art-113", .plazo, "general", .meses, (some ⟨.ge, 6, 1⟩), none, false, false, "antes del acto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-114:001", "art-114", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-115:001", "art-115", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-117:001", "art-117", .plazo, "cne", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "no mayor de"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-118:001", "art-118", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-119:001", "art-119", .umbral, "persona_natural", .anios, (some ⟨.ge, 18, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-120:001", "art-120", .tasa, "administracion", .puntosBase, (some ⟨.ge, 20000, 3⟩), none, false, false, "mayoria"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-120:002", "art-120", .tasa, "general", .puntosBase, (some ⟨.ge, 20000, 3⟩), none, false, false, "fracción de votos"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-121:001", "art-121", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-123:001", "art-123", .plazo, "general", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-124:001", "art-124", .tasa, "general", .puntosBase, (some ⟨.ge, 1000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-128:001", "art-128", .plazo, "juez", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-129:001", "art-129", .tasa, "general", .puntosBase, (some ⟨.ge, 10000, 3⟩), none, false, false, "al menos"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-129:002", "art-129", .plazo, "general", .horas, (some ⟨.eq, 72, 1⟩), (some ⟨.eq, 72, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-129:003", "art-129", .tasa, "general", .puntosBase, (some ⟨.ge, 20000, 3⟩), none, false, false, "fracción de votos"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-130:001", "art-130", .plazo, "general", .horas, (some ⟨.eq, 72, 1⟩), (some ⟨.eq, 72, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-130:002", "art-130", .tasa, "general", .puntosBase, (some ⟨.ge, 20000, 3⟩), none, false, false, "fracción de votos"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-130:003", "art-130", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-130:004", "art-130", .plazo, "cne", .dias, none, (some ⟨.le, 7, 1⟩), false, false, "como máximo"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-131:001", "art-131", .tasa, "cne", .puntosBase, (some ⟨.ge, 2500, 1⟩), none, false, false, "al menos"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-131:002", "art-131", .plazo, "cne", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "hasta"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-131:003", "art-131", .tasa, "administracion", .puntosBase, (some ⟨.ge, 20000, 3⟩), none, false, false, "mayoria"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-134:001", "art-134", .tasa, "general", .puntosBase, (some ⟨.ge, 500, 1⟩), none, false, false, "al menos"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-134:002", "art-134", .tasa, "general", .puntosBase, (some ⟨.ge, 25, 1⟩), none, false, false, "al menos"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-136:001", "art-136", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-137:001", "art-137", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-138:001", "art-138", .plazo, "general", .anios, (some ⟨.gt, 1, 1⟩), none, false, false, "después de"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-138:002", "art-138", .tasa, "general", .puntosBase, (some ⟨.ge, 20000, 3⟩), none, false, false, "fracción de votos"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-138:003", "art-138", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-139:001", "art-139", .plazo, "juez", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "dentro de"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-140:001", "art-140", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "como máximo"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-142:001", "art-142", .umbral, "persona_natural", .anios, (some ⟨.ge, 35, 1⟩), none, false, false, "cumplido"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-143:001", "art-143", .plazo, "general", .dias, none, (some ⟨.le, 45, 1⟩), false, false, "dentro de"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-143:002", "art-143", .tasa, "general", .puntosBase, (some ⟨.ge, 4000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-143:003", "art-143", .tasa, "general", .puntosBase, (some ⟨.gt, 1000, 1⟩), none, false, false, "mayor"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-144:001", "art-144", .plazo, "general", .dias, none, (some ⟨.le, 10, 1⟩), false, false, "dentro de"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-144:002", "art-144", .plazo, "general", .dias, none, (some ⟨.le, 45, 1⟩), false, false, "dentro de"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-144:003", "art-144", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-144:004", "art-144", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "hasta"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-145:001", "art-145", .tasa, "general", .puntosBase, (some ⟨.ge, 20000, 3⟩), none, false, false, "fracción de votos"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-145:002", "art-145", .tasa, "juez", .puntosBase, (some ⟨.ge, 20000, 3⟩), none, false, false, "fracción de votos"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-146:001", "art-146", .plazo, "general", .meses, none, (some ⟨.le, 3, 1⟩), false, false, "como máximo"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-146:002", "art-146", .plazo, "cne", .horas, (some ⟨.eq, 48, 1⟩), (some ⟨.eq, 48, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-146:003", "art-146", .plazo, "general", .anios, none, (some ⟨.le, 1, 1⟩), false, false, "o menos"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-148:001", "art-148", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-148:002", "art-148", .plazo, "cne", .dias, none, (some ⟨.le, 7, 1⟩), false, false, "como máximo"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-150:001", "art-150", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-152:001", "art-152", .prohibicion, "administracion", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-153:001", "art-153", .plazo, "administracion", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-158:001", "art-158", .plazo, "militar_policial", .diasHabiles, none, (some ⟨.le, 180, 1⟩), false, false, "como máximo"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-158:002", "art-158", .plazo, "militar_policial", .diasHabiles, none, (some ⟨.le, 30, 1⟩), false, false, "como máximo"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-158:003", "art-158", .plazo, "juez", .horas, none, (some ⟨.le, 24, 1⟩), false, false, "dentro de"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-161:001", "art-161", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-164:001", "art-164", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-166:001", "art-166", .plazo, "juez", .horas, none, (some ⟨.le, 48, 1⟩), false, false, "dentro de"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-166:002", "art-166", .plazo, "administracion", .dias, none, (some ⟨.le, 60, 1⟩), false, false, "como máximo"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-166:003", "art-166", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "hasta"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-174:001", "art-174", .prohibicion, "general", .otra, none, none, false, false, "prohibicion_expresa"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-176:001", "art-176", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-179:001", "art-179", .plazo, "general", .anios, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-180:001", "art-180", .plazo, "general", .anios, (some ⟨.ge, 10, 1⟩), none, false, false, "al menos"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-182:001", "art-182", .plazo, "juez", .anios, (some ⟨.eq, 9, 1⟩), (some ⟨.eq, 9, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-182:002", "art-182", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-182:003", "art-182", .plazo, "juez", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-182:004", "art-182", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-183:001", "art-183", .plazo, "general", .anios, (some ⟨.ge, 10, 1⟩), none, false, false, "al menos"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-185:001", "art-185", .plazo, "juez", .dias, none, (some ⟨.le, 60, 1⟩), false, true, "hasta"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-189:001", "art-189", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-192:001", "art-192", .plazo, "general", .anios, (some ⟨.ge, 10, 1⟩), none, false, false, "al menos"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-192:002", "art-192", .plazo, "general", .anios, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-193:001", "art-193", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-196:001", "art-196", .plazo, "general", .anios, (some ⟨.ge, 10, 1⟩), none, false, false, "al menos"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-196:002", "art-196", .plazo, "juez", .anios, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-200:001", "art-200", .plazo, "general", .anios, (some ⟨.ge, 3, 1⟩), none, false, false, "no menor"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-200:002", "art-200", .plazo, "general", .anios, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-205:001", "art-205", .plazo, "persona_natural", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-205:002", "art-205", .plazo, "persona_natural", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-207:001", "art-207", .tasa, "general", .puntosBase, (some ⟨.eq, 5000, 1⟩), (some ⟨.eq, 5000, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-207:002", "art-207", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-207:003", "art-207", .plazo, "general", .anios, none, (some ⟨.le, 5, 1⟩), false, false, "durante los últimos"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-218:001", "art-218", .plazo, "cne", .anios, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-218:002", "art-218", .plazo, "cne", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-218:003", "art-218", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-220:001", "art-220", .plazo, "tce", .anios, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-220:002", "art-220", .plazo, "tce", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-220:003", "art-220", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-220:004", "art-220", .plazo, "tce", .anios, (some ⟨.ge, 10, 1⟩), none, false, false, "al menos"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-230:001", "art-230", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-232:001", "art-232", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-235:001", "art-235", .plazo, "administracion", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-236:001", "art-236", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-244:001", "art-244", .tasa, "general", .puntosBase, (some ⟨.gt, 500, 1⟩), none, false, false, "superior"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-245:001", "art-245", .plazo, "general", .dias, none, (some ⟨.le, 120, 1⟩), false, false, "como máximo"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-245:002", "art-245", .tasa, "general", .puntosBase, (some ⟨.ge, 20000, 3⟩), none, false, false, "fracción de votos"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-245:003", "art-245", .plazo, "general", .dias, none, (some ⟨.le, 45, 1⟩), false, false, "como máximo"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-245:004", "art-245", .plazo, "general", .dias, (some ⟨.eq, 45, 1⟩), (some ⟨.eq, 45, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-247:001", "art-247", .tasa, "general", .puntosBase, (some ⟨.gt, 700, 1⟩), none, false, true, "mayor"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-249:001", "art-249", .umbral, "general", .otra, (some ⟨.eq, 40, 1⟩), (some ⟨.eq, 40, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-251:001", "art-251", .plazo, "general", .anios, (some ⟨.eq, 4, 1⟩), (some ⟨.eq, 4, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-257:001", "art-257", .tasa, "administracion", .puntosBase, (some ⟨.ge, 20000, 3⟩), none, false, true, "al menos"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-269:001", "art-269", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-271:001", "art-271", .tasa, "administracion", .puntosBase, (some ⟨.ge, 1500, 1⟩), none, false, false, "al menos"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-271:002", "art-271", .tasa, "administracion", .puntosBase, (some ⟨.ge, 500, 1⟩), none, false, false, "no inferior"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-281:001", "art-281", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-282:001", "art-282", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-290:001", "art-290", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-295:001", "art-295", .plazo, "juez", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-295:002", "art-295", .plazo, "juez", .dias, (some ⟨.ge, 60, 1⟩), none, false, false, "antes del acto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-295:003", "art-295", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-295:004", "art-295", .plazo, "general", .dias, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-295:005", "art-295", .plazo, "general", .dias, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-295:006", "art-295", .tasa, "general", .puntosBase, (some ⟨.ge, 20000, 3⟩), none, false, false, "fracción de votos"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-298:001", "art-298", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-299:001", "art-299", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-308:001", "art-308", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-312:001", "art-312", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-313:001", "art-313", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-318:001", "art-318", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-321:001", "art-321", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-322:001", "art-322", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-323:001", "art-323", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-326:001", "art-326", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-327:001", "art-327", .prohibicion, "empleador", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-328:001", "art-328", .umbral, "trabajador", .sbu, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-329:001", "art-329", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-330:001", "art-330", .prohibicion, "trabajador", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-331:001", "art-331", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-332:001", "art-332", .prohibicion, "trabajador", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-355:001", "art-355", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-357:001", "art-357", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-366:001", "art-366", .obligacion, "administracion", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-376:001", "art-376", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-381:001", "art-381", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-398:001", "art-398", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-401:001", "art-401", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-402:001", "art-402", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-407:001", "art-407", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-418:001", "art-418", .plazo, "general", .dias, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-424:001", "art-424", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-428:001", "art-428", .plazo, "juez", .dias, none, (some ⟨.le, 45, 1⟩), false, false, "no mayor de"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-431:001", "art-431", .tasa, "juez", .puntosBase, (some ⟨.ge, 20000, 3⟩), none, false, false, "fracción de votos"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-431:002", "art-431", .tasa, "juez", .puntosBase, (some ⟨.ge, 20000, 3⟩), none, false, false, "mayoria"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-432:001", "art-432", .plazo, "general", .anios, (some ⟨.eq, 9, 1⟩), (some ⟨.eq, 9, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-432:002", "art-432", .plazo, "general", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-433:001", "art-433", .plazo, "general", .anios, (some ⟨.ge, 10, 1⟩), none, false, false, "al menos"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-433:002", "art-433", .plazo, "general", .anios, none, (some ⟨.le, 10, 1⟩), false, false, "durante los últimos"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-435:001", "art-435", .plazo, "juez", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-441:001", "art-441", .tasa, "general", .puntosBase, (some ⟨.ge, 800, 1⟩), none, false, false, "al menos"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-441:002", "art-441", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-441:003", "art-441", .tasa, "general", .puntosBase, (some ⟨.ge, 20000, 3⟩), none, false, false, "mayoria"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-442:001", "art-442", .tasa, "general", .puntosBase, (some ⟨.ge, 100, 1⟩), none, false, false, "al menos"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-442:002", "art-442", .plazo, "general", .dias, (some ⟨.ge, 90, 1⟩), none, false, false, "al menos"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-442:003", "art-442", .plazo, "general", .dias, none, (some ⟨.le, 45, 1⟩), false, false, "dentro de"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-442:004", "art-442", .tasa, "general", .puntosBase, (some ⟨.ge, 5000, 1⟩), none, false, false, "al menos"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-442:005", "art-442", .plazo, "cne", .dias, none, (some ⟨.le, 7, 1⟩), false, false, "dentro de"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-444:001", "art-444", .tasa, "general", .puntosBase, (some ⟨.eq, 20000, 3⟩), (some ⟨.eq, 20000, 3⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-444:002", "art-444", .tasa, "general", .puntosBase, (some ⟨.eq, 1200, 1⟩), (some ⟨.eq, 1200, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:art-444:003", "art-444", .tasa, "general", .puntosBase, (some ⟨.ge, 5000, 1⟩), none, false, false, "mayoria"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "persona_natural", .dias, none, (some ⟨.le, 120, 1⟩), false, false, "como máximo"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:disposicion-transitoria-primera:002", "disposicion-transitoria-primera", .plazo, "general", .dias, none, (some ⟨.le, 360, 1⟩), false, false, "como máximo"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:disposicion-transitoria-primera:003", "disposicion-transitoria-primera", .plazo, "general", .anios, none, (some ⟨.le, 8, 1⟩), false, false, "no exceder"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "persona_natural", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:disposicion-transitoria-segunda:002", "disposicion-transitoria-segunda", .plazo, "general", .dias, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:disposicion-transitoria-novena:001", "disposicion-transitoria-novena", .plazo, "general", .dias, none, (some ⟨.le, 360, 1⟩), false, true, "no mayor de"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:disposicion-transitoria-decima:001", "disposicion-transitoria-decima", .plazo, "administracion", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:disposicion-transitoria-duodecima:001", "disposicion-transitoria-duodecima", .plazo, "cne", .dias, (some ⟨.eq, 45, 1⟩), (some ⟨.eq, 45, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:disposicion-transitoria-decimosexta:001", "disposicion-transitoria-decimosexta", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:disposicion-transitoria-decimoseptima:001", "disposicion-transitoria-decimoseptima", .plazo, "administracion", .anios, none, (some ⟨.le, 2, 1⟩), false, false, "dentro de"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:disposicion-transitoria-decimoseptima:002", "disposicion-transitoria-decimoseptima", .tasa, "administracion", .puntosBase, (some ⟨.ge, 50, 1⟩), none, false, false, "al menos"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:disposicion-transitoria-decimoseptima:003", "disposicion-transitoria-decimoseptima", .tasa, "administracion", .puntosBase, (some ⟨.eq, 600, 1⟩), (some ⟨.eq, 600, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:disposicion-transitoria-decimonovena:001", "disposicion-transitoria-decimonovena", .plazo, "administracion", .anios, none, (some ⟨.le, 3, 1⟩), false, true, "dentro de"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:disposicion-transitoria-vigesima:001", "disposicion-transitoria-vigesima", .plazo, "general", .anios, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:disposicion-transitoria-vigesimoprimera:001", "disposicion-transitoria-vigesimoprimera", .umbral, "trabajador", .sbu, none, (some ⟨.le, 15000, 1⟩), false, false, "como máximo"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:disposicion-transitoria-vigesimoprimera:002", "disposicion-transitoria-vigesimoprimera", .umbral, "trabajador", .sbu, none, (some ⟨.le, 500, 1⟩), false, false, "como máximo"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:disposicion-transitoria-vigesimosegunda:001", "disposicion-transitoria-vigesimosegunda", .tasa, "administracion", .puntosBase, (some ⟨.ge, 50, 1⟩), none, false, false, "no inferior"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:disposicion-transitoria-vigesimosegunda:002", "disposicion-transitoria-vigesimosegunda", .tasa, "administracion", .puntosBase, (some ⟨.ge, 400, 1⟩), none, false, false, "al menos"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:disposicion-transitoria-vigesimotercera:001", "disposicion-transitoria-vigesimotercera", .plazo, "institucion_financiera", .dias, none, (some ⟨.le, 180, 1⟩), false, true, "dentro de"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:disposicion-transitoria-vigesimocuarta:001", "disposicion-transitoria-vigesimocuarta", .plazo, "general", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "como máximo"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:disposicion-transitoria-vigesimocuarta:002", "disposicion-transitoria-vigesimocuarta", .plazo, "general", .dias, none, (some ⟨.le, 180, 1⟩), false, false, "como máximo"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:disposicion-transitoria-vigesimosexta:001", "disposicion-transitoria-vigesimosexta", .plazo, "general", .dias, (some ⟨.eq, 360, 1⟩), (some ⟨.eq, 360, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:disposicion-transitoria-vigesimoseptima:001", "disposicion-transitoria-vigesimoseptima", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:disposicion-transitoria-vigesimoseptima:002", "disposicion-transitoria-vigesimoseptima", .tasa, "general", .puntosBase, (some ⟨.eq, 500, 1⟩), (some ⟨.eq, 500, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:disposicion-transitoria-vigesimonovena:001", "disposicion-transitoria-vigesimonovena", .plazo, "general", .anios, (some ⟨.eq, 1, 1⟩), (some ⟨.eq, 1, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:disposicion-transitoria-vigesimonovena:002", "disposicion-transitoria-vigesimonovena", .plazo, "general", .anios, (some ⟨.eq, 2, 1⟩), (some ⟨.eq, 2, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:disposicion-transitoria-trigesima:001", "disposicion-transitoria-trigesima", .plazo, "general", .dias, (some ⟨.eq, 360, 1⟩), (some ⟨.eq, 360, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:disposicion-transitoria-trigesima:002", "disposicion-transitoria-trigesima", .plazo, "general", .dias, none, (some ⟨.le, 360, 1⟩), false, false, "como máximo"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:disposicion-general-tercera:001", "disposicion-general-tercera", .obligacion, "juez", .otra, none, none, false, true, "mandato_obligatorio"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:regimen-de-transicion--art-3:001", "regimen-de-transicion--art-3", .plazo, "cne", .dias, none, (some ⟨.le, 30, 1⟩), false, false, "como máximo"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:regimen-de-transicion--art-4:001", "regimen-de-transicion--art-4", .tasa, "general", .puntosBase, (some ⟨.eq, 100, 1⟩), (some ⟨.eq, 100, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:regimen-de-transicion--art-6:001", "regimen-de-transicion--art-6", .tasa, "general", .puntosBase, (some ⟨.ge, 3500, 1⟩), none, false, false, "al menos"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:regimen-de-transicion--art-9:001", "regimen-de-transicion--art-9", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:regimen-de-transicion--art-9:002", "regimen-de-transicion--art-9", .plazo, "general", .dias, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:regimen-de-transicion--art-9:003", "regimen-de-transicion--art-9", .plazo, "general", .dias, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:regimen-de-transicion--art-12:001", "regimen-de-transicion--art-12", .umbral, "general", .centavosUsd, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:regimen-de-transicion--art-12:002", "regimen-de-transicion--art-12", .umbral, "general", .centavosUsd, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:regimen-de-transicion--art-12:003", "regimen-de-transicion--art-12", .umbral, "general", .centavosUsd, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:regimen-de-transicion--art-12:004", "regimen-de-transicion--art-12", .umbral, "general", .centavosUsd, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:regimen-de-transicion--art-12:005", "regimen-de-transicion--art-12", .umbral, "general", .centavosUsd, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:regimen-de-transicion--art-12:006", "regimen-de-transicion--art-12", .tasa, "general", .puntosBase, none, (some ⟨.le, 6000, 1⟩), false, false, "como máximo"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:regimen-de-transicion--art-12:007", "regimen-de-transicion--art-12", .umbral, "general", .centavosUsd, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:regimen-de-transicion--art-14:001", "regimen-de-transicion--art-14", .prohibicion, "general", .otra, none, none, false, true, "prohibicion_expresa"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:regimen-de-transicion--art-17:001", "regimen-de-transicion--art-17", .plazo, "general", .dias, (some ⟨.eq, 5, 1⟩), (some ⟨.eq, 5, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:regimen-de-transicion--art-20:001", "regimen-de-transicion--art-20", .plazo, "general", .meses, (some ⟨.eq, 18, 1⟩), (some ⟨.eq, 18, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:regimen-de-transicion--art-20:002", "regimen-de-transicion--art-20", .plazo, "persona_natural", .meses, (some ⟨.eq, 18, 1⟩), (some ⟨.eq, 18, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:regimen-de-transicion--art-21:001", "regimen-de-transicion--art-21", .plazo, "juez", .dias, (some ⟨.eq, 10, 1⟩), (some ⟨.eq, 10, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:regimen-de-transicion--art-23:001", "regimen-de-transicion--art-23", .plazo, "juez", .anios, (some ⟨.eq, 3, 1⟩), (some ⟨.eq, 3, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:regimen-de-transicion--art-23:002", "regimen-de-transicion--art-23", .plazo, "general", .anios, (some ⟨.eq, 6, 1⟩), (some ⟨.eq, 6, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:regimen-de-transicion--art-23:003", "regimen-de-transicion--art-23", .plazo, "general", .anios, (some ⟨.eq, 9, 1⟩), (some ⟨.eq, 9, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:regimen-de-transicion--art-29:001", "regimen-de-transicion--art-29", .plazo, "persona_natural", .dias, (some ⟨.eq, 15, 1⟩), (some ⟨.eq, 15, 1⟩), false, false, "exacto"⟩,
      ⟨"constitucion-de-la-republica-del-ecuador:regimen-de-transicion--art-29:002", "regimen-de-transicion--art-29", .plazo, "persona_natural", .dias, (some ⟨.eq, 120, 1⟩), (some ⟨.eq, 120, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_creacion_del_canton_archidona : ModeloNorma :=
  { slug := "creacion-del-canton-archidona"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := ["art-4"]
    articulosL4 := ["art-1", "art-2", "art-3"]
    articulosEstructurales := ["disposicion-transitoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"creacion-del-canton-archidona:art-4:001", "art-4", .umbral, "administracion", .otra, (some ⟨.eq, 10000000, 1⟩), (some ⟨.eq, 10000000, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_creacion_del_canton_atahualpa : ModeloNorma :=
  { slug := "creacion-del-canton-atahualpa"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := ["art-4"]
    articulosL4 := ["art-1", "art-2", "art-3"]
    articulosEstructurales := ["disposicion-transitoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"creacion-del-canton-atahualpa:art-4:001", "art-4", .umbral, "administracion", .otra, (some ⟨.eq, 10000000, 1⟩), (some ⟨.eq, 10000000, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_creacion_del_canton_catamayo : ModeloNorma :=
  { slug := "creacion-del-canton-catamayo"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := ["art-3"]
    articulosL4 := ["art-1", "art-2"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := [
      ⟨"creacion-del-canton-catamayo:art-3:001", "art-3", .umbral, "administracion", .otra, (some ⟨.eq, 10000000, 1⟩), (some ⟨.eq, 10000000, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_creacion_del_canton_echeandia_lccechandia : ModeloNorma :=
  { slug := "creacion-del-canton-echeandia-lccechandia"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := ["art-4"]
    articulosL4 := ["art-1", "art-2", "art-3"]
    articulosEstructurales := ["disposicion-transitoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"creacion-del-canton-echeandia-lccechandia:art-4:001", "art-4", .umbral, "administracion", .otra, (some ⟨.eq, 10000000, 1⟩), (some ⟨.eq, 10000000, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_creacion_del_canton_el_triunfo : ModeloNorma :=
  { slug := "creacion-del-canton-el-triunfo"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := ["art-4", "disposicion-transitoria-primera"]
    articulosL4 := ["art-1", "art-2", "art-3"]
    articulosEstructurales := ["disposicion-transitoria-segunda"]
    reglas := [
      ⟨"creacion-del-canton-el-triunfo:art-4:001", "art-4", .umbral, "administracion", .otra, (some ⟨.eq, 10000000, 1⟩), (some ⟨.eq, 10000000, 1⟩), false, false, "exacto"⟩,
      ⟨"creacion-del-canton-el-triunfo:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_creacion_del_canton_huaquillas : ModeloNorma :=
  { slug := "creacion-del-canton-huaquillas"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 5
    totalUnidadesVigentes := 5
    articulosEjecutables := ["art-3"]
    articulosL4 := ["art-1", "art-2"]
    articulosEstructurales := ["art-4", "disposicion-transitoria-unica"]
    reglas := [
      ⟨"creacion-del-canton-huaquillas:art-3:001", "art-3", .umbral, "administracion", .otra, (some ⟨.eq, 19000000, 1⟩), (some ⟨.eq, 19000000, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_creacion_del_canton_la_troncal : ModeloNorma :=
  { slug := "creacion-del-canton-la-troncal"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 7
    totalUnidadesVigentes := 7
    articulosEjecutables := ["art-4", "disposicion-transitoria-primera"]
    articulosL4 := ["art-1", "art-2", "art-3"]
    articulosEstructurales := ["disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := [
      ⟨"creacion-del-canton-la-troncal:art-4:001", "art-4", .umbral, "administracion", .otra, (some ⟨.eq, 10000000, 1⟩), (some ⟨.eq, 10000000, 1⟩), false, false, "exacto"⟩,
      ⟨"creacion-del-canton-la-troncal:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, (some ⟨.eq, 180, 1⟩), (some ⟨.eq, 180, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_creacion_del_canton_mira : ModeloNorma :=
  { slug := "creacion-del-canton-mira"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 5
    totalUnidadesVigentes := 5
    articulosEjecutables := ["art-4"]
    articulosL4 := ["art-1", "art-2", "art-3"]
    articulosEstructurales := ["art-5"]
    reglas := [
      ⟨"creacion-del-canton-mira:art-4:001", "art-4", .umbral, "administracion", .otra, (some ⟨.eq, 4000000, 1⟩), (some ⟨.eq, 4000000, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_creacion_del_canton_montalvo : ModeloNorma :=
  { slug := "creacion-del-canton-montalvo"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := ["art-4"]
    articulosL4 := ["art-1", "art-2", "art-3"]
    articulosEstructurales := ["disposicion-transitoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"creacion-del-canton-montalvo:art-4:001", "art-4", .umbral, "administracion", .otra, (some ⟨.eq, 10000000, 1⟩), (some ⟨.eq, 10000000, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_creacion_del_canton_pedro_carbo : ModeloNorma :=
  { slug := "creacion-del-canton-pedro-carbo"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 5
    totalUnidadesVigentes := 5
    articulosEjecutables := ["art-3"]
    articulosL4 := ["art-1", "art-2"]
    articulosEstructurales := ["disposicion-transitoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"creacion-del-canton-pedro-carbo:art-3:001", "art-3", .umbral, "administracion", .otra, (some ⟨.eq, 10000000, 1⟩), (some ⟨.eq, 10000000, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_creacion_del_canton_tosagua : ModeloNorma :=
  { slug := "creacion-del-canton-tosagua"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := ["art-4"]
    articulosL4 := ["art-1", "art-2", "art-3"]
    articulosEstructurales := ["disposicion-transitoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"creacion-del-canton-tosagua:art-4:001", "art-4", .umbral, "administracion", .otra, (some ⟨.eq, 10000000, 1⟩), (some ⟨.eq, 10000000, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_creacion_del_canton_yantzaza : ModeloNorma :=
  { slug := "creacion-del-canton-yantzaza"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := ["art-3", "disposicion-transitoria-primera"]
    articulosL4 := ["art-1", "art-2"]
    articulosEstructurales := ["art-4", "disposicion-transitoria-segunda"]
    reglas := [
      ⟨"creacion-del-canton-yantzaza:art-3:001", "art-3", .umbral, "administracion", .otra, (some ⟨.eq, 10000000, 1⟩), (some ⟨.eq, 10000000, 1⟩), false, false, "exacto"⟩,
      ⟨"creacion-del-canton-yantzaza:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "general", .dias, (some ⟨.eq, 30, 1⟩), (some ⟨.eq, 30, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_creacion_de_la_provincia_de_orellana : ModeloNorma :=
  { slug := "ley-de-creacion-de-la-provincia-de-orellana"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 8
    totalUnidadesVigentes := 8
    articulosEjecutables := ["art-5"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-creacion-de-la-provincia-de-orellana:art-5:001", "art-5", .umbral, "general", .otra, (some ⟨.eq, 5000000000, 1⟩), (some ⟨.eq, 5000000000, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_creacion_de_la_provincia_de_santa_elena : ModeloNorma :=
  { slug := "ley-de-creacion-de-la-provincia-de-santa-elena"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 12
    totalUnidadesVigentes := 12
    articulosEjecutables := ["disposicion-transitoria-segunda", "disposicion-transitoria-tercera"]
    articulosL4 := ["art-1", "art-2", "art-3"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-transitoria-sexta", "disposicion-transitoria-septima", "disposicion-transitoria-octava", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-creacion-de-la-provincia-de-santa-elena:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "persona_natural", .dias, none, (some ⟨.le, 10, 1⟩), false, false, "dentro de"⟩,
      ⟨"ley-de-creacion-de-la-provincia-de-santa-elena:disposicion-transitoria-tercera:001", "disposicion-transitoria-tercera", .plazo, "juez", .dias, none, (some ⟨.le, 90, 1⟩), false, true, "dentro de"⟩
    ]
  }

def modelo_ley_de_creacion_de_la_provincia_de_santo_domingo_de_los_tsachilas : ModeloNorma :=
  { slug := "ley-de-creacion-de-la-provincia-de-santo-domingo-de-los-tsachilas"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 11
    totalUnidadesVigentes := 11
    articulosEjecutables := ["disposicion-transitoria-segunda"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "disposicion-general-unica"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-creacion-de-la-provincia-de-santo-domingo-de-los-tsachilas:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "juez", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_creacion_de_la_provincia_de_sucumbios : ModeloNorma :=
  { slug := "ley-de-creacion-de-la-provincia-de-sucumbios"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 13
    totalUnidadesVigentes := 13
    articulosEjecutables := ["disposicion-transitoria-segunda"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-creacion-de-la-provincia-de-sucumbios:disposicion-transitoria-segunda:001", "disposicion-transitoria-segunda", .plazo, "juez", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_creacion_del_canton_alfredo_baquerizo_moreno : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-alfredo-baquerizo-moreno"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := ["art-4", "disposicion-transitoria-primera"]
    articulosL4 := ["art-1", "art-2", "art-3"]
    articulosEstructurales := ["disposicion-transitoria-segunda"]
    reglas := [
      ⟨"ley-de-creacion-del-canton-alfredo-baquerizo-moreno:art-4:001", "art-4", .umbral, "administracion", .otra, (some ⟨.eq, 30000000, 1⟩), (some ⟨.eq, 30000000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-creacion-del-canton-alfredo-baquerizo-moreno:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "juez", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_creacion_del_canton_arajuno : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-arajuno"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 9
    totalUnidadesVigentes := 9
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera", "disposicion-final-unica"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_atacames : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-atacames"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 7
    totalUnidadesVigentes := 7
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4", "art-5"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_balao : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-balao"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 7
    totalUnidadesVigentes := 7
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_balsas : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-balsas"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 5
    totalUnidadesVigentes := 5
    articulosEjecutables := ["art-4", "disposicion-transitoria-unica"]
    articulosL4 := ["art-1", "art-2"]
    articulosEstructurales := ["art-3"]
    reglas := [
      ⟨"ley-de-creacion-del-canton-balsas:art-4:001", "art-4", .umbral, "administracion", .otra, (some ⟨.eq, 30000000, 1⟩), (some ⟨.eq, 30000000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-creacion-del-canton-balsas:disposicion-transitoria-unica:001", "disposicion-transitoria-unica", .plazo, "juez", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_creacion_del_canton_bolivar_lcc_bolivar : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-bolivar-lcc-bolivar"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 5
    totalUnidadesVigentes := 5
    articulosEjecutables := ["art-4"]
    articulosL4 := ["art-1", "art-2", "art-3"]
    articulosEstructurales := ["art-5"]
    reglas := [
      ⟨"ley-de-creacion-del-canton-bolivar-lcc-bolivar:art-4:001", "art-4", .umbral, "administracion", .otra, (some ⟨.eq, 20000000, 1⟩), (some ⟨.eq, 20000000, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_creacion_del_canton_buena_fe : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-buena-fe"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 7
    totalUnidadesVigentes := 7
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_camilo_ponce_enriquez : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-camilo-ponce-enriquez"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 7
    totalUnidadesVigentes := 7
    articulosEjecutables := ["art-4"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-5"]
    articulosEstructurales := ["disposicion-transitoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-creacion-del-canton-camilo-ponce-enriquez:art-4:001", "art-4", .obligacion, "general", .otra, none, none, false, true, "mandato_obligatorio"⟩
    ]
  }

def modelo_ley_de_creacion_del_canton_carlos_julio_arosemena_tola : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-carlos-julio-arosemena-tola"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 7
    totalUnidadesVigentes := 7
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_centinela_del_condor : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-centinela-del-condor"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := ["disposicion-transitoria-primera"]
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-segunda"]
    reglas := [
      ⟨"ley-de-creacion-del-canton-centinela-del-condor:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "juez", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_creacion_del_canton_cevallos_lcc_canton_cevallos : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-cevallos-lcc-canton-cevallos"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 7
    totalUnidadesVigentes := 7
    articulosEjecutables := ["art-4", "disposicion-transitoria-primera"]
    articulosL4 := ["art-1", "art-2", "art-3"]
    articulosEstructurales := ["disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-creacion-del-canton-cevallos-lcc-canton-cevallos:art-4:001", "art-4", .umbral, "administracion", .otra, (some ⟨.eq, 30000000, 1⟩), (some ⟨.eq, 30000000, 1⟩), false, false, "exacto"⟩,
      ⟨"ley-de-creacion-del-canton-cevallos-lcc-canton-cevallos:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "juez", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_creacion_del_canton_chaguarpamba : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-chaguarpamba"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := ["art-4"]
    articulosL4 := ["art-1", "art-2", "art-3"]
    articulosEstructurales := ["disposicion-transitoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-creacion-del-canton-chaguarpamba:art-4:001", "art-4", .umbral, "administracion", .otra, (some ⟨.eq, 30000000, 1⟩), (some ⟨.eq, 30000000, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_creacion_del_canton_chambo : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-chambo"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 7
    totalUnidadesVigentes := 7
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_chilla : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-chilla"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 7
    totalUnidadesVigentes := 7
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-4"]
    articulosEstructurales := ["art-3", "disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_chordeleg : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-chordeleg"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-unica", "disposicion-final-unica"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_colimes : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-colimes"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 7
    totalUnidadesVigentes := 7
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_cuyabeno : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-cuyabeno"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := ["disposicion-transitoria-primera"]
    articulosL4 := ["art-1", "art-2", "art-3"]
    articulosEstructurales := ["disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-creacion-del-canton-cuyabeno:disposicion-transitoria-primera:001", "disposicion-transitoria-primera", .plazo, "juez", .dias, (some ⟨.eq, 90, 1⟩), (some ⟨.eq, 90, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_creacion_del_canton_deleg : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-deleg"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 7
    totalUnidadesVigentes := 7
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda", "disposicion-final-unica"]
    reglas := []
  }

def modelo_ley_de_creacion_del_canton_duran : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-duran"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := ["art-4"]
    articulosL4 := ["art-1", "art-2", "art-3"]
    articulosEstructurales := ["disposicion-transitoria-unica", "disposicion-final-unica"]
    reglas := [
      ⟨"ley-de-creacion-del-canton-duran:art-4:001", "art-4", .umbral, "administracion", .otra, (some ⟨.eq, 50000000, 1⟩), (some ⟨.eq, 50000000, 1⟩), false, false, "exacto"⟩
    ]
  }

def modelo_ley_de_creacion_del_canton_el_chaco : ModeloNorma :=
  { slug := "ley-de-creacion-del-canton-el-chaco"
    area := .a5ConstitucionalTerritorialDerechos
    totalUnidadesCorpus := 6
    totalUnidadesVigentes := 6
    articulosEjecutables := []
    articulosL4 := ["art-1", "art-2", "art-3", "art-4"]
    articulosEstructurales := ["disposicion-transitoria-primera", "disposicion-transitoria-segunda"]
    reglas := []
  }

def modelosShard02 : List ModeloNorma := [
  modelo_constitucion_de_la_republica_del_ecuador,
  modelo_creacion_del_canton_archidona,
  modelo_creacion_del_canton_atahualpa,
  modelo_creacion_del_canton_catamayo,
  modelo_creacion_del_canton_echeandia_lccechandia,
  modelo_creacion_del_canton_el_triunfo,
  modelo_creacion_del_canton_huaquillas,
  modelo_creacion_del_canton_la_troncal,
  modelo_creacion_del_canton_mira,
  modelo_creacion_del_canton_montalvo,
  modelo_creacion_del_canton_pedro_carbo,
  modelo_creacion_del_canton_tosagua,
  modelo_creacion_del_canton_yantzaza,
  modelo_ley_de_creacion_de_la_provincia_de_orellana,
  modelo_ley_de_creacion_de_la_provincia_de_santa_elena,
  modelo_ley_de_creacion_de_la_provincia_de_santo_domingo_de_los_tsachilas,
  modelo_ley_de_creacion_de_la_provincia_de_sucumbios,
  modelo_ley_de_creacion_del_canton_alfredo_baquerizo_moreno,
  modelo_ley_de_creacion_del_canton_arajuno,
  modelo_ley_de_creacion_del_canton_atacames,
  modelo_ley_de_creacion_del_canton_balao,
  modelo_ley_de_creacion_del_canton_balsas,
  modelo_ley_de_creacion_del_canton_bolivar_lcc_bolivar,
  modelo_ley_de_creacion_del_canton_buena_fe,
  modelo_ley_de_creacion_del_canton_camilo_ponce_enriquez,
  modelo_ley_de_creacion_del_canton_carlos_julio_arosemena_tola,
  modelo_ley_de_creacion_del_canton_centinela_del_condor,
  modelo_ley_de_creacion_del_canton_cevallos_lcc_canton_cevallos,
  modelo_ley_de_creacion_del_canton_chaguarpamba,
  modelo_ley_de_creacion_del_canton_chambo,
  modelo_ley_de_creacion_del_canton_chilla,
  modelo_ley_de_creacion_del_canton_chordeleg,
  modelo_ley_de_creacion_del_canton_colimes,
  modelo_ley_de_creacion_del_canton_cuyabeno,
  modelo_ley_de_creacion_del_canton_deleg,
  modelo_ley_de_creacion_del_canton_duran,
  modelo_ley_de_creacion_del_canton_el_chaco
]

noncomputable def shard02FielAlCorpus : Bool :=
  modeloFielAlCorpus modelo_constitucion_de_la_republica_del_ecuador LeyesEc.Corpus.«constitucion-de-la-republica-del-ecuador» &&
  modeloFielAlCorpus modelo_creacion_del_canton_archidona LeyesEc.Corpus.«creacion-del-canton-archidona» &&
  modeloFielAlCorpus modelo_creacion_del_canton_atahualpa LeyesEc.Corpus.«creacion-del-canton-atahualpa» &&
  modeloFielAlCorpus modelo_creacion_del_canton_catamayo LeyesEc.Corpus.«creacion-del-canton-catamayo» &&
  modeloFielAlCorpus modelo_creacion_del_canton_echeandia_lccechandia LeyesEc.Corpus.«creacion-del-canton-echeandia-lccechandia» &&
  modeloFielAlCorpus modelo_creacion_del_canton_el_triunfo LeyesEc.Corpus.«creacion-del-canton-el-triunfo» &&
  modeloFielAlCorpus modelo_creacion_del_canton_huaquillas LeyesEc.Corpus.«creacion-del-canton-huaquillas» &&
  modeloFielAlCorpus modelo_creacion_del_canton_la_troncal LeyesEc.Corpus.«creacion-del-canton-la-troncal» &&
  modeloFielAlCorpus modelo_creacion_del_canton_mira LeyesEc.Corpus.«creacion-del-canton-mira» &&
  modeloFielAlCorpus modelo_creacion_del_canton_montalvo LeyesEc.Corpus.«creacion-del-canton-montalvo» &&
  modeloFielAlCorpus modelo_creacion_del_canton_pedro_carbo LeyesEc.Corpus.«creacion-del-canton-pedro-carbo» &&
  modeloFielAlCorpus modelo_creacion_del_canton_tosagua LeyesEc.Corpus.«creacion-del-canton-tosagua» &&
  modeloFielAlCorpus modelo_creacion_del_canton_yantzaza LeyesEc.Corpus.«creacion-del-canton-yantzaza» &&
  modeloFielAlCorpus modelo_ley_de_creacion_de_la_provincia_de_orellana LeyesEc.Corpus.«ley-de-creacion-de-la-provincia-de-orellana» &&
  modeloFielAlCorpus modelo_ley_de_creacion_de_la_provincia_de_santa_elena LeyesEc.Corpus.«ley-de-creacion-de-la-provincia-de-santa-elena» &&
  modeloFielAlCorpus modelo_ley_de_creacion_de_la_provincia_de_santo_domingo_de_los_tsachilas LeyesEc.Corpus.«ley-de-creacion-de-la-provincia-de-santo-domingo-de-los-tsachilas» &&
  modeloFielAlCorpus modelo_ley_de_creacion_de_la_provincia_de_sucumbios LeyesEc.Corpus.«ley-de-creacion-de-la-provincia-de-sucumbios» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_alfredo_baquerizo_moreno LeyesEc.Corpus.«ley-de-creacion-del-canton-alfredo-baquerizo-moreno» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_arajuno LeyesEc.Corpus.«ley-de-creacion-del-canton-arajuno» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_atacames LeyesEc.Corpus.«ley-de-creacion-del-canton-atacames» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_balao LeyesEc.Corpus.«ley-de-creacion-del-canton-balao» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_balsas LeyesEc.Corpus.«ley-de-creacion-del-canton-balsas» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_bolivar_lcc_bolivar LeyesEc.Corpus.«ley-de-creacion-del-canton-bolivar-lcc-bolivar» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_buena_fe LeyesEc.Corpus.«ley-de-creacion-del-canton-buena-fe» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_camilo_ponce_enriquez LeyesEc.Corpus.«ley-de-creacion-del-canton-camilo-ponce-enriquez» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_carlos_julio_arosemena_tola LeyesEc.Corpus.«ley-de-creacion-del-canton-carlos-julio-arosemena-tola» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_centinela_del_condor LeyesEc.Corpus.«ley-de-creacion-del-canton-centinela-del-condor» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_cevallos_lcc_canton_cevallos LeyesEc.Corpus.«ley-de-creacion-del-canton-cevallos-lcc-canton-cevallos» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_chaguarpamba LeyesEc.Corpus.«ley-de-creacion-del-canton-chaguarpamba» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_chambo LeyesEc.Corpus.«ley-de-creacion-del-canton-chambo» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_chilla LeyesEc.Corpus.«ley-de-creacion-del-canton-chilla» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_chordeleg LeyesEc.Corpus.«ley-de-creacion-del-canton-chordeleg» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_colimes LeyesEc.Corpus.«ley-de-creacion-del-canton-colimes» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_cuyabeno LeyesEc.Corpus.«ley-de-creacion-del-canton-cuyabeno» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_deleg LeyesEc.Corpus.«ley-de-creacion-del-canton-deleg» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_duran LeyesEc.Corpus.«ley-de-creacion-del-canton-duran» &&
  modeloFielAlCorpus modelo_ley_de_creacion_del_canton_el_chaco LeyesEc.Corpus.«ley-de-creacion-del-canton-el-chaco»

theorem shard02_fiel_al_corpus :
    shard02FielAlCorpus = true := by
  decide +kernel

end LeyesEc.Ejecutable.A5.Normas02
