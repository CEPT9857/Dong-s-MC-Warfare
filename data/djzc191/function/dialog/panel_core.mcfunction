# 打开191模拟器主面板（动态对话框，支持djzcAPI注入）
function djzc191:game/lib_api_dialog_fetch
data modify storage djzc191:panel api_body set from storage djzc191:api_dialog body
data modify storage djzc191:panel api_label set from storage djzc191:api_dialog label
function djzc191:dialog/panel_dialog with storage djzc191:panel
