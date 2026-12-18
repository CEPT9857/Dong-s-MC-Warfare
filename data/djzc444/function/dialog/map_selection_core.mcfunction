#为对话框塞入参数
execute if score api djzc.option matches 1 run function djzc999:api/build
#聚合多Addon注入片段
data modify storage djzc:game map_selection_body_api set value ""
execute if score api djzc.option matches 1 if data storage djzc:api map_selection_body_api run data modify storage djzc:game map_selection_body_api set from storage djzc:api map_selection_body_api
data modify storage djzc:game map_selection_label_api set value ""
execute if score api djzc.option matches 1 if data storage djzc:api map_selection_label_api run data modify storage djzc:game map_selection_label_api set from storage djzc:api map_selection_label_api
#准备map_selection注入片段
function djzc444:dialog/map_selection_dialog with storage djzc:game