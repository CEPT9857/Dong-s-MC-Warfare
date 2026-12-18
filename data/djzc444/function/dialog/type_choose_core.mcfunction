scoreboard players reset @s djzc.type_choose
#重置计分板，防止BUG

#传入兵种开关状态和字体颜色
execute store result storage djzc:type_manage jzb int 1 run scoreboard players get jzb djzc.type
execute if score jzb djzc.type matches 0 run data modify storage djzc:type_manage jzb_color set value "red"
execute if score jzb djzc.type matches 1 run data modify storage djzc:type_manage jzb_color set value "green"
#近战兵的参数
execute store result storage djzc:type_manage jjs int 1 run scoreboard players get jjs djzc.type
execute if score jjs djzc.type matches 0 run data modify storage djzc:type_manage jjs_color set value "red"
execute if score jjs djzc.type matches 1 run data modify storage djzc:type_manage jjs_color set value "green"
#狙击手的参数
execute store result storage djzc:type_manage fkb int 1 run scoreboard players get fkb djzc.type
execute if score fkb djzc.type matches 0 run data modify storage djzc:type_manage fkb_color set value "red"
execute if score fkb djzc.type matches 1 run data modify storage djzc:type_manage fkb_color set value "green"
#防空兵的参数
execute store result storage djzc:type_manage ltjd int 1 run scoreboard players get ltjd djzc.type
execute if score ltjd djzc.type matches 0 run data modify storage djzc:type_manage ltjd_color set value "red"
execute if score ltjd djzc.type matches 1 run data modify storage djzc:type_manage ltjd_color set value "green"
#航空兵的参数
execute store result storage djzc:type_manage scj int 1 run scoreboard players get scj djzc.type
execute if score scj djzc.type matches 0 run data modify storage djzc:type_manage scj_color set value "red"
execute if score scj djzc.type matches 1 run data modify storage djzc:type_manage scj_color set value "green"
#三叉戟兵的参数
execute store result storage djzc:type_manage yqb int 1 run scoreboard players get yqb djzc.type
execute if score yqb djzc.type matches 0 run data modify storage djzc:type_manage yqb_color set value "red"
execute if score yqb djzc.type matches 1 run data modify storage djzc:type_manage yqb_color set value "green"
#游骑兵的参数
execute store result storage djzc:type_manage ggne int 1 run scoreboard players get ggne djzc.type
execute if score ggne djzc.type matches 0 run data modify storage djzc:type_manage ggne_color set value "red"
execute if score ggne djzc.type matches 1 run data modify storage djzc:type_manage ggne_color set value "green"
#干员·冈格尼尔的参数
execute store result storage djzc:type_manage bzb int 1 run scoreboard players get bzb djzc.type
execute if score bzb djzc.type matches 0 run data modify storage djzc:type_manage bzb_color set value "red"
execute if score bzb djzc.type matches 1 run data modify storage djzc:type_manage bzb_color set value "green"
#板载兵的参数

execute if score api djzc.option matches 1 run function djzc999:api/build
#聚合多Addon注入片段
#准备type_choose_label_api片段：api=1时从djzc:api读取，否则用空串（不注入）
data modify storage djzc:type_manage type_choose_label_api set value ""
execute if score api djzc.option matches 1 if data storage djzc:api type_choose_label_api run data modify storage djzc:type_manage type_choose_label_api set from storage djzc:api type_choose_label_api

#准备type_choose_status_bar_api片段：api=1时从djzc:api读取，否则用空串（不注入）
data modify storage djzc:type_manage type_choose_status_bar_api set value ""
execute if score api djzc.option matches 1 if data storage djzc:api type_choose_status_bar_api run data modify storage djzc:type_manage type_choose_status_bar_api set from storage djzc:api type_choose_status_bar_api

#准备type_choose_body_api片段：api=1时从djzc:api读取，否则用空串（不注入）
data modify storage djzc:type_manage type_choose_body_api set value ""
execute if score api djzc.option matches 1 if data storage djzc:api type_choose_body_api run data modify storage djzc:type_manage type_choose_body_api set from storage djzc:api type_choose_body_api

function djzc444:dialog/type_choose_dialog with storage djzc:type_manage
#启动兵种选择系统
#相关存储代码在second.mcfunction中运行