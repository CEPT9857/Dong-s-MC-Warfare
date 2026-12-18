execute if score api djzc.option matches 1 run function djzc999:api/build
#聚合多Addon注入片段
data modify storage djzc:game userbook_body_api set value ""
execute if score api djzc.option matches 1 if data storage djzc:api userbook_body_api run data modify storage djzc:game userbook_body_api set from storage djzc:api userbook_body_api
data modify storage djzc:game userbook_label_api set value ""
execute if score api djzc.option matches 1 if data storage djzc:api userbook_label_api run data modify storage djzc:game userbook_label_api set from storage djzc:api userbook_label_api
#准备userbook注入片段
function djzc444:dialog/userbook_dialog with storage djzc:game
#相关存储代码在time_game中运行