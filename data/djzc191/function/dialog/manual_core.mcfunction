# 准备QBZ-191说明书对话框参数与API注入片段并显示
function djzc191:game/lib_keybind_build_hud_strings
function djzc191:game/lib_api_dialog_fetch
data modify storage djzc191:hud api_body set from storage djzc191:api_dialog body
data modify storage djzc191:hud api_label set from storage djzc191:api_dialog label
function djzc191:dialog/manual_dialog with storage djzc191:hud
