# 191模拟器常驻接入冬季战场API：注册djzc191分槽、测试假人控制台注入片段与七框默认透传路由（可重复调用）
# 冬战API存储缺失时补建基础键，单行版只在检测到冬季战场API存储后由load调用本函数
execute unless data storage djzc:api addons run data modify storage djzc:api addons set value []
execute unless data storage djzc:api addon_slots run data modify storage djzc:api addon_slots set value {}
execute unless data storage djzc:api addon_registered run data modify storage djzc:api addon_registered set value {}
# 注册Addon名字，已注册时不重复追加
execute unless data storage djzc:api addon_registered.djzc191 run data modify storage djzc:api addons append value "djzc191"
data modify storage djzc:api addon_registered.djzc191 set value 1b
# 测试假人控制台191按钮组注入片段（仅扩展模式api=1时由对话框核心聚合进按钮区）
data modify storage djzc:api addon_slots.djzc191.test_dummy_label_api set value ',{"label":{"translate":"djzc191.ui.panel.give","fallback":"获取QBZ-191全套","color":"gold"},"action":{"type":"run_command","command":"function djzc191:weapon/qbz191_kit"}},{"label":{"translate":"djzc191.ui.panel.qbu201","fallback":"获取QBU-201","color":"light_purple"},"action":{"type":"run_command","command":"function djzc191:weapon/qbu201"}},{"label":{"translate":"djzc191.ui.panel.mag","fallback":"获取弹匣","color":"yellow"},"action":{"type":"run_command","command":"function djzc191:weapon/qbz191_mag"}},{"label":{"translate":"djzc191.ui.panel.ammo","fallback":"获取弹药","color":"gold"},"action":{"type":"run_command","command":"function djzc191:weapon/ammo_58"}},{"label":{"translate":"djzc191.ui.panel.armor","fallback":"获取防弹全甲","color":"aqua"},"action":{"type":"run_command","command":"function djzc191:weapon/ballistic_armor"}},{"label":{"translate":"djzc191.ui.panel.asm","fallback":"兵工装配","color":"green"},"action":{"type":"run_command","command":"trigger djzc191_asm set 1"}},{"label":{"translate":"djzc191.ui.panel.manual","fallback":"操作说明书","color":"aqua"},"action":{"type":"run_command","command":"trigger djzc191_manual set 1"}},{"label":{"translate":"djzc191.ui.panel.telemetry","fallback":"弹道遥测","color":"gold"},"action":{"type":"run_command","command":"trigger djzc191_telemetry set 1"}},{"label":{"translate":"djzc191.ui.panel.clear","fallback":"清除在场弹头","color":"red"},"action":{"type":"run_command","command":"function djzc191:game/lib_combat_clear_bullets"}}'
# 七框默认透传路由：槽位缺键、空串或默认占位时填入191透传处理器，第三方Addon写入自己的函数ID后保留不覆盖
execute unless data storage djzc:api type_choose_api run data modify storage djzc:api type_choose_api set value "djzc191:game/lib_api_route_type_choose"
execute if data storage djzc:api {type_choose_api:""} run data modify storage djzc:api type_choose_api set value "djzc191:game/lib_api_route_type_choose"
execute if data storage djzc:api {type_choose_api:"djzc999:api/noop"} run data modify storage djzc:api type_choose_api set value "djzc191:game/lib_api_route_type_choose"
execute unless data storage djzc:api type_manage_api run data modify storage djzc:api type_manage_api set value "djzc191:game/lib_api_route_type_manage"
execute if data storage djzc:api {type_manage_api:""} run data modify storage djzc:api type_manage_api set value "djzc191:game/lib_api_route_type_manage"
execute if data storage djzc:api {type_manage_api:"djzc999:api/noop"} run data modify storage djzc:api type_manage_api set value "djzc191:game/lib_api_route_type_manage"
execute unless data storage djzc:api op_api run data modify storage djzc:api op_api set value "djzc191:game/lib_api_route_op"
execute if data storage djzc:api {op_api:""} run data modify storage djzc:api op_api set value "djzc191:game/lib_api_route_op"
execute if data storage djzc:api {op_api:"djzc999:api/noop"} run data modify storage djzc:api op_api set value "djzc191:game/lib_api_route_op"
execute unless data storage djzc:api userbook_api run data modify storage djzc:api userbook_api set value "djzc191:game/lib_api_route_userbook"
execute if data storage djzc:api {userbook_api:""} run data modify storage djzc:api userbook_api set value "djzc191:game/lib_api_route_userbook"
execute if data storage djzc:api {userbook_api:"djzc999:api/noop"} run data modify storage djzc:api userbook_api set value "djzc191:game/lib_api_route_userbook"
execute unless data storage djzc:api tp_system_api run data modify storage djzc:api tp_system_api set value "djzc191:game/lib_api_route_tp_system"
execute if data storage djzc:api {tp_system_api:""} run data modify storage djzc:api tp_system_api set value "djzc191:game/lib_api_route_tp_system"
execute if data storage djzc:api {tp_system_api:"djzc999:api/noop"} run data modify storage djzc:api tp_system_api set value "djzc191:game/lib_api_route_tp_system"
execute unless data storage djzc:api map_selection_api run data modify storage djzc:api map_selection_api set value "djzc191:game/lib_api_route_map_selection"
execute if data storage djzc:api {map_selection_api:""} run data modify storage djzc:api map_selection_api set value "djzc191:game/lib_api_route_map_selection"
execute if data storage djzc:api {map_selection_api:"djzc999:api/noop"} run data modify storage djzc:api map_selection_api set value "djzc191:game/lib_api_route_map_selection"
execute unless data storage djzc:api test_dummy_api run data modify storage djzc:api test_dummy_api set value "djzc191:game/lib_api_route_test_dummy"
execute if data storage djzc:api {test_dummy_api:""} run data modify storage djzc:api test_dummy_api set value "djzc191:game/lib_api_route_test_dummy"
execute if data storage djzc:api {test_dummy_api:"djzc999:api/noop"} run data modify storage djzc:api test_dummy_api set value "djzc191:game/lib_api_route_test_dummy"
