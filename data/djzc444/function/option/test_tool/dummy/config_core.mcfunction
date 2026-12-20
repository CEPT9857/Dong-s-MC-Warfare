# 汇总测试假人控制台参数并打开唯一控制台：包含选中假人状态、生命值控件和召唤器模式控件
data modify storage djzc:test_dummy mode_ini set value 1
execute if score @s djzc.test_dummy_mode matches 1..3 store result storage djzc:test_dummy mode_ini int 1 run scoreboard players get @s djzc.test_dummy_mode
data modify storage djzc:test_dummy template_save_config set value 'function djzc444:option/test_tool/dummy/save_config {hp: $(hp), mode: $(mode), team: $(team_sel)}'
data modify storage djzc:test_dummy template_type_0 set value 'function djzc444:option/test_tool/dummy/type_pick {hp: $(hp), mode: $(mode), type: 0}'
data modify storage djzc:test_dummy template_type_1 set value 'function djzc444:option/test_tool/dummy/type_pick {hp: $(hp), mode: $(mode), type: 1}'
data modify storage djzc:test_dummy template_type_2 set value 'function djzc444:option/test_tool/dummy/type_pick {hp: $(hp), mode: $(mode), type: 2}'
data modify storage djzc:test_dummy template_type_3 set value 'function djzc444:option/test_tool/dummy/type_pick {hp: $(hp), mode: $(mode), type: 3}'
data modify storage djzc:test_dummy template_type_4 set value 'function djzc444:option/test_tool/dummy/type_pick {hp: $(hp), mode: $(mode), type: 4}'
data modify storage djzc:test_dummy template_type_5 set value 'function djzc444:option/test_tool/dummy/type_pick {hp: $(hp), mode: $(mode), type: 5}'
data modify storage djzc:test_dummy template_type_6 set value 'function djzc444:option/test_tool/dummy/type_pick {hp: $(hp), mode: $(mode), type: 6}'
data modify storage djzc:test_dummy template_type_7 set value 'function djzc444:option/test_tool/dummy/type_pick {hp: $(hp), mode: $(mode), type: 7}'
data modify storage djzc:test_dummy template_type_8 set value 'function djzc444:option/test_tool/dummy/type_pick {hp: $(hp), mode: $(mode), type: 8}'
# 未选中假人时的占位数据与默认生成参数：默认20，玩家保存过默认假人生命上限（djzc.test_dummy_def_hp，10..200）时以其为准
data modify storage djzc:test_dummy sel_state set value "none"
data modify storage djzc:test_dummy uid set value 0
data modify storage djzc:test_dummy hi set value 20
data modify storage djzc:test_dummy hd set value 0
data modify storage djzc:test_dummy hm set value 20
data modify storage djzc:test_dummy hp_ini set value 20
execute if score @s djzc.test_dummy_def_hp matches 10..200 store result storage djzc:test_dummy hm int 1 run scoreboard players get @s djzc.test_dummy_def_hp
execute if score @s djzc.test_dummy_def_hp matches 10..200 store result storage djzc:test_dummy hi int 1 run scoreboard players get @s djzc.test_dummy_def_hp
execute if score @s djzc.test_dummy_def_hp matches 10..200 store result storage djzc:test_dummy hp_ini int 1 run scoreboard players get @s djzc.test_dummy_def_hp
data modify storage djzc:test_dummy team set value "none"
data modify storage djzc:test_dummy team_color set value "gray"
data modify storage djzc:test_dummy team_none_ini set value true
data modify storage djzc:test_dummy team_ct_ini set value false
data modify storage djzc:test_dummy team_t_ini set value false
data modify storage djzc:test_dummy type set value "none"
# 未选中假人时兵种显示玩家持久化的默认假人兵种（djzc.test_dummy_def_type，0/未设置时为无兵种）
execute if score @s djzc.test_dummy_def_type matches 1 run data modify storage djzc:test_dummy type set value "jzb"
execute if score @s djzc.test_dummy_def_type matches 2 run data modify storage djzc:test_dummy type set value "jjs"
execute if score @s djzc.test_dummy_def_type matches 3 run data modify storage djzc:test_dummy type set value "fkb"
execute if score @s djzc.test_dummy_def_type matches 4 run data modify storage djzc:test_dummy type set value "ltjd"
execute if score @s djzc.test_dummy_def_type matches 5 run data modify storage djzc:test_dummy type set value "scj"
execute if score @s djzc.test_dummy_def_type matches 6 run data modify storage djzc:test_dummy type set value "yqb"
execute if score @s djzc.test_dummy_def_type matches 7 run data modify storage djzc:test_dummy type set value "ggne"
execute if score @s djzc.test_dummy_def_type matches 8 run data modify storage djzc:test_dummy type set value "bzb"
data modify storage djzc:test_dummy head_color set value "dark_gray"
data modify storage djzc:test_dummy chest_color set value "dark_gray"
data modify storage djzc:test_dummy legs_color set value "dark_gray"
data modify storage djzc:test_dummy feet_color set value "dark_gray"
data modify storage djzc:test_dummy mainhand_color set value "dark_gray"
data modify storage djzc:test_dummy offhand_color set value "dark_gray"
execute if score api djzc.option matches 1 run function djzc999:api/build
# 聚合多Addon注入片段
data modify storage djzc:test_dummy test_dummy_body_api set value ""
execute if score api djzc.option matches 1 if data storage djzc:api test_dummy_body_api run data modify storage djzc:test_dummy test_dummy_body_api set from storage djzc:api test_dummy_body_api
data modify storage djzc:test_dummy test_dummy_label_api set value ""
execute if score api djzc.option matches 1 if data storage djzc:api test_dummy_label_api run data modify storage djzc:test_dummy test_dummy_label_api set from storage djzc:api test_dummy_label_api
execute unless entity @e[type=mannequin,tag=djzc.test_dummy_sel] run function djzc444:option/test_tool/dummy/config_dialog with storage djzc:test_dummy
execute unless entity @e[type=mannequin,tag=djzc.test_dummy_sel] run return 0
# 有选中假人时收集编号、生命、各槽位装备状态和队伍，填入对话框宏参数并打开控制台
data modify storage djzc:test_dummy sel_state set value "sel"
execute store result storage djzc:test_dummy uid int 1 run scoreboard players get @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] djzc.test_dummy_uid
execute store result storage djzc:test_dummy hm int 1 run scoreboard players get @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] djzc.test_dummy_hp
data modify storage djzc:test_dummy hp_ini set from storage djzc:test_dummy hm
execute store result score #hp_now djzc.test_dummy_calc run data get entity @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] Health 10
scoreboard players operation #hi djzc.test_dummy_calc = #hp_now djzc.test_dummy_calc
scoreboard players operation #hi djzc.test_dummy_calc /= #ten djzc.test_dummy_calc
scoreboard players operation #hd djzc.test_dummy_calc = #hp_now djzc.test_dummy_calc
scoreboard players operation #hd djzc.test_dummy_calc %= #ten djzc.test_dummy_calc
execute store result storage djzc:test_dummy hi int 1 run scoreboard players get #hi djzc.test_dummy_calc
execute store result storage djzc:test_dummy hd int 1 run scoreboard players get #hd djzc.test_dummy_calc
# 槽位有装备显示绿色，空槽显示深灰色
execute if items entity @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] armor.head * run data modify storage djzc:test_dummy head_color set value "green"
execute if items entity @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] armor.chest * run data modify storage djzc:test_dummy chest_color set value "green"
execute if items entity @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] armor.legs * run data modify storage djzc:test_dummy legs_color set value "green"
execute if items entity @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] armor.feet * run data modify storage djzc:test_dummy feet_color set value "green"
execute if items entity @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] weapon.mainhand * run data modify storage djzc:test_dummy mainhand_color set value "green"
execute if items entity @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] weapon.offhand * run data modify storage djzc:test_dummy offhand_color set value "green"
# 队伍状态
execute if entity @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1,team=CT] run data modify storage djzc:test_dummy team set value "CT"
execute if entity @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1,team=CT] run data modify storage djzc:test_dummy team_color set value "dark_aqua"
execute if entity @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1,team=T] run data modify storage djzc:test_dummy team set value "T"
execute if entity @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1,team=T] run data modify storage djzc:test_dummy team_color set value "dark_red"
execute if entity @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1,team=CT] run data modify storage djzc:test_dummy team_none_ini set value false
execute if entity @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1,team=CT] run data modify storage djzc:test_dummy team_ct_ini set value true
execute if entity @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1,team=T] run data modify storage djzc:test_dummy team_none_ini set value false
execute if entity @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1,team=T] run data modify storage djzc:test_dummy team_t_ini set value true
# 兵种状态，对应翻译键djzc.type_<兵种名>
execute if score @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] djzc.test_dummy_type matches 1 run data modify storage djzc:test_dummy type set value "jzb"
execute if score @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] djzc.test_dummy_type matches 2 run data modify storage djzc:test_dummy type set value "jjs"
execute if score @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] djzc.test_dummy_type matches 3 run data modify storage djzc:test_dummy type set value "fkb"
execute if score @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] djzc.test_dummy_type matches 4 run data modify storage djzc:test_dummy type set value "ltjd"
execute if score @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] djzc.test_dummy_type matches 5 run data modify storage djzc:test_dummy type set value "scj"
execute if score @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] djzc.test_dummy_type matches 6 run data modify storage djzc:test_dummy type set value "yqb"
execute if score @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] djzc.test_dummy_type matches 7 run data modify storage djzc:test_dummy type set value "ggne"
execute if score @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] djzc.test_dummy_type matches 8 run data modify storage djzc:test_dummy type set value "bzb"
function djzc444:option/test_tool/dummy/config_dialog with storage djzc:test_dummy