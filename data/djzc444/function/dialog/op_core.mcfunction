execute store result storage djzc444:op boost int 1 run scoreboard players get boost djzc.option
execute if score boost djzc.option matches 0 run data modify storage djzc444:op boost_color set value "red"
execute if score boost djzc.option matches 1 run data modify storage djzc444:op boost_color set value "green"

execute store result storage djzc444:op debug int 1 run scoreboard players get debug djzc.option
execute if score debug djzc.option matches 0 run data modify storage djzc444:op debug_color set value "red"
execute if score debug djzc.option matches 1 run data modify storage djzc444:op debug_color set value "green"

execute store result storage djzc444:op gameflow int 1 run scoreboard players get game djzc.gameflow
execute if score game djzc.gameflow matches 0 run data modify storage djzc444:op gameflow_color set value "red"
execute if score game djzc.gameflow matches 1 run data modify storage djzc444:op gameflow_color set value "green"

execute store result storage djzc444:op harmony int 1 run scoreboard players get harmony djzc.option
execute if score harmony djzc.option matches 0 run data modify storage djzc444:op harmony_color set value "red"
execute if score harmony djzc.option matches 1 run data modify storage djzc444:op harmony_color set value "green"

execute store result storage djzc444:op missile_mode int 1 run scoreboard players get missile_mode djzc.option
execute if score missile_mode djzc.option matches 0 run data modify storage djzc444:op missile_mode_color set value "yellow"
execute if score missile_mode djzc.option matches 1 run data modify storage djzc444:op missile_mode_color set value "green"

execute store result storage djzc444:op track_type int 1 run scoreboard players get track_type djzc.option
execute if score track_type djzc.option matches 0 run data modify storage djzc444:op track_type_color set value "yellow"
execute if score track_type djzc.option matches 1 run data modify storage djzc444:op track_type_color set value "green"

execute store result storage djzc444:op api int 1 run scoreboard players get api djzc.option
execute if score api djzc.option matches 0 run data modify storage djzc444:op api_color set value "green"
execute if score api djzc.option matches 1 run data modify storage djzc444:op api_color set value "yellow"

execute store result storage djzc444:op ciallo_reply int 1 run scoreboard players get ciallo_reply djzc.option
execute if score ciallo_reply djzc.option matches 0 run data modify storage djzc444:op ciallo_reply_color set value "green"
execute if score ciallo_reply djzc.option matches 1 run data modify storage djzc444:op ciallo_reply_color set value "yellow"
#把状态塞进命令存储，在对话框里可以调用
#为对话框塞入参数
execute if score api djzc.option matches 1 run function djzc999:api/build
#聚合多Addon注入片段
data modify storage djzc444:op op_body_api set value ""
execute if score api djzc.option matches 1 if data storage djzc:api op_body_api run data modify storage djzc444:op op_body_api set from storage djzc:api op_body_api
data modify storage djzc444:op op_label_api set value ""
execute if score api djzc.option matches 1 if data storage djzc:api op_label_api run data modify storage djzc444:op op_label_api set from storage djzc:api op_label_api
#准备op注入片段
function djzc444:dialog/op_dialog with storage djzc444:op