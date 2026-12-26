execute if score api djzc.option matches 0 run return run tellraw @s [{translate:"djzc.msg.no_api",fallback:"检测到冬季战场运行在兼容模式，若想启用Addon，请切换为扩展模式。"},{translate:"djzc.msg.click_frame",fallback:"[ %1$s ]",with:[{translate:"djzc.dialog.op.ext_mode",fallback:"切换到扩展模式","color":"gold",underlined:true}],click_event:{action:"run_command",command:"function djzc999:initialize"}}]
#在兼容模式下发送提示，提醒用户启用扩展模式

execute unless data storage djzc:api addons run data modify storage djzc:api addons set value []
execute unless data storage djzc:api addon_slots run data modify storage djzc:api addon_slots set value {}
execute unless data storage djzc:api addon_registered run data modify storage djzc:api addon_registered set value {}
execute unless data storage djzc:api addon_slots.djzc999 run data modify storage djzc:api addon_slots.djzc999 set value {}
execute unless data storage djzc:api addon_registered.djzc999 run data modify storage djzc:api addons append value "djzc999"
data modify storage djzc:api addon_registered.djzc999 set value 1b
#声明并注册Addon名字

data modify storage djzc:api type_choose_api set value "djzc999:type_choose_api_handler"
#填充示例接口路由

data modify storage djzc:api addon_slots.djzc999.op_body_api set value ',{"type":"plain_message","contents":{"translate":"djzc.api.example_text","fallback":"示例文本","color":"aqua","hover_event":{"action":"show_text","value":{"translate":"djzc.api.example_button.tooltip","fallback":"当你看到这个按钮，说明示例Addon已经启动，它会在冬季战场API影响的各种位置出现，提示你可以修改它"}},"click_event":{"action":"show_dialog","dialog":"djzc999:api_tutorial"}}}'
data modify storage djzc:api addon_slots.djzc999.userbook_body_api set from storage djzc:api addon_slots.djzc999.op_body_api
data modify storage djzc:api addon_slots.djzc999.tp_system_body_api set from storage djzc:api addon_slots.djzc999.op_body_api
data modify storage djzc:api addon_slots.djzc999.map_selection_body_api set from storage djzc:api addon_slots.djzc999.op_body_api
data modify storage djzc:api addon_slots.djzc999.type_choose_body_api set from storage djzc:api addon_slots.djzc999.op_body_api
data modify storage djzc:api addon_slots.djzc999.type_manage_body_api set from storage djzc:api addon_slots.djzc999.op_body_api
data modify storage djzc:api addon_slots.djzc999.test_dummy_body_api set from storage djzc:api addon_slots.djzc999.op_body_api
#在djzc999分槽的body注入示例文本

data modify storage djzc:api addon_slots.djzc999.op_label_api set value ',{"label":{"translate":"djzc.api.example_button.label","fallback":"示例按钮","color":"aqua"},"tooltip":{"translate":"djzc.api.example_button.tooltip","fallback":"当你看到这个按钮，说明示例Addon已经启动，它会在冬季战场API影响的各种位置出现，提示你可以修改它"},"action":{"type":"show_dialog","dialog":"djzc999:api_tutorial"}}'
data modify storage djzc:api addon_slots.djzc999.userbook_label_api set from storage djzc:api addon_slots.djzc999.op_label_api
data modify storage djzc:api addon_slots.djzc999.tp_system_label_api set from storage djzc:api addon_slots.djzc999.op_label_api
data modify storage djzc:api addon_slots.djzc999.map_selection_label_api set from storage djzc:api addon_slots.djzc999.op_label_api
data modify storage djzc:api addon_slots.djzc999.type_choose_label_api set from storage djzc:api addon_slots.djzc999.op_label_api
data modify storage djzc:api addon_slots.djzc999.type_manage_label_api set from storage djzc:api addon_slots.djzc999.op_label_api
data modify storage djzc:api addon_slots.djzc999.test_dummy_label_api set from storage djzc:api addon_slots.djzc999.op_label_api
data modify storage djzc:api addon_slots.djzc999.djzc191_body_api set from storage djzc:api addon_slots.djzc999.op_body_api
data modify storage djzc:api addon_slots.djzc999.djzc191_label_api set from storage djzc:api addon_slots.djzc999.op_label_api
#向djzc191对话框专用槽位注入示例文本与示例按钮
#在djzc999分槽的label注入示例按钮

data modify storage djzc:api addon_slots.djzc999.type_choose_status_bar_api set value ',{"text":" | "},{"translate":"djzc.api.example_text","fallback":"示例文本","color":"aqua","hover_event":{"action":"show_text","value":{"translate":"djzc.api.example_button.tooltip","fallback":"当你看到这个按钮，说明示例Addon已经启动，它会在冬季战场API影响的各种位置出现，提示你可以修改它"}},"click_event":{"action":"show_dialog","dialog":"djzc999:api_tutorial"}}'
#在djzc999分槽的状态栏注入示例文本

function djzc999:api/build
#刷新聚合结果