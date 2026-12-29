# 按注册表 gs_router 字段返回当前枪械枪匠台入口
function djzc191:game/lib_keybind_resolve_gun
execute unless data storage djzc191:kb_ui def.gs_router run return 0
function djzc191:game/lib_keybind_back_to_gunsmith_macro with storage djzc191:kb_ui def
