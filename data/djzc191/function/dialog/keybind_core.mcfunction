# 按注册表武器 code 分派键位总览面板（with storage djzc191:kb_ui def）
execute unless data storage djzc191:kb_ui def{code:191} unless data storage djzc191:kb_ui def{code:201} run return 0
function djzc191:game/lib_api_dialog_fetch
data modify storage djzc191:kb_ui api_body set from storage djzc191:api_dialog body
data modify storage djzc191:kb_ui api_label set from storage djzc191:api_dialog label
$function djzc191:dialog/keybind_$(code)_dialog with storage djzc191:kb_ui
