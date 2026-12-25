advancement grant @s only djzc191:root
execute unless score @s djzc191.prev_hold matches 1 run scoreboard players set @s djzc191.hud_cd 45
scoreboard players set @s djzc191.prev_hold 1
scoreboard players set @s djzc191.prev_bayo_hold 0
execute unless score @s djzc191.state matches 0 run scoreboard players set @s djzc191.hud_cd 45
# 持枪每tick处理：读取导气/快慢机、推进三连发与动画帧、兜底清理非开镜移速修饰符、刷新极简AAA战术HUD
scoreboard players set @s djzc191.gas 0
$execute if items entity @s $(slot) *[minecraft:custom_data~{gas:1b}] run scoreboard players set @s djzc191.gas 1
$execute if items entity @s $(slot) *[minecraft:custom_data~{gas:2b}] run scoreboard players set @s djzc191.gas 2
scoreboard players set @s djzc191.firemode 0
$execute if items entity @s $(slot) *[minecraft:custom_data~{firemode:1b}] run scoreboard players set @s djzc191.firemode 1
$execute if items entity @s $(slot) *[minecraft:custom_data~{firemode:2b}] run scoreboard players set @s djzc191.firemode 2
execute if score @s djzc191.burst_rem matches 1.. if score @s djzc191.rpm_cd matches ..0 unless score @s djzc191.state matches 2 unless score @s djzc191.state matches 8 run function djzc191:game/lib_animation_fire_single_round with storage djzc191:hand
$data modify storage djzc191:kb_slot slot set value "$(slot)"
execute if data storage djzc191:hand {slot:"weapon.mainhand"} run data modify storage djzc191:kb_slot nbt_path set value "SelectedItem"
execute if data storage djzc191:hand {slot:"weapon.offhand"} run data modify storage djzc191:kb_slot nbt_path set value "equipment.offhand"
data modify storage djzc191:kb_slot gun_type set value "191"
function djzc191:game/lib_keybind_check_gun_slot with storage djzc191:kb_slot
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{djzc191_gun:1b,ctrl_mode:2b}] unless items entity @s weapon.mainhand *[minecraft:custom_data~{bayonet:1b}] run function djzc191:game/lib_animation_tick_ie_leftclick
execute if score #act_rel djzc191.tmp matches 1 run function djzc191:game/lib_animation_start_reload
execute if score #act_gs djzc191.tmp matches 1 run function djzc191:game/lib_gunsmith_open
execute if score #act_ins djzc191.tmp matches 1 run function djzc191:game/lib_animation_start_inspect
execute if score #act_ext djzc191.tmp matches 1 run function djzc191:game/lib_animation_cycle_firemode
scoreboard players set @s djzc191.ad_held 0
execute if predicate djzc191:input/ad_any run scoreboard players set @s djzc191.ad_held 1
execute if score @s djzc191.state matches 1 run function djzc191:game/lib_animation_tick_fire with storage djzc191:hand
execute if score @s djzc191.state matches 2 run function djzc191:game/lib_animation_tick_reload with storage djzc191:hand
execute if score @s djzc191.state matches 3 run function djzc191:game/lib_animation_tick_inspect with storage djzc191:hand
execute if score @s djzc191.state matches 4 run function djzc191:game/lib_animation_tick_aim_in with storage djzc191:hand
execute if score @s djzc191.state matches 5 run function djzc191:game/lib_animation_tick_aim_hold with storage djzc191:hand
execute if score @s djzc191.state matches 6 run function djzc191:game/lib_animation_tick_aim_fire with storage djzc191:hand
execute if score @s djzc191.state matches 7 run function djzc191:game/lib_animation_tick_aim_out with storage djzc191:hand
execute if score @s djzc191.state matches 8 run function djzc191:game/lib_animation_tick_stab with storage djzc191:hand
# 非开镜状态(state不在4..6)兜底清除移速修饰符
execute if score @s djzc191.zoom_mode matches 1.. unless score @s djzc191.state matches 4..6 run function djzc191:game/lib_animation_clear_ads_zoom
# 若存在高优先级 ActionBar 警告（如无弹匣/换弹中断），保留提示，绝不覆盖
execute if score @s djzc191.warn_cd matches 1.. run return 0
# 按需显示状态栏：空闲超时(hud_cd=0)后不输出 ActionBar，兼容其他数据包/模组状态栏
execute if score @s djzc191.hud_cd matches ..0 run return 0
# 刺刀模式极简 HUD
$execute if items entity @s $(slot) *[minecraft:custom_data~{bayonet:1b}] run title @s actionbar ["",{"translate":"djzc191.hud.bayonet_prefix","fallback":"安装了刺刀的","color":"red","bold":false},{"translate":"item.djzc191.qbz191","fallback":"QBZ-191","color":"white","bold":true}]
$execute if items entity @s $(slot) *[minecraft:custom_data~{bayonet:1b}] run return 0

data modify storage djzc191:hud gas_col set value "green"
execute if score @s djzc191.gas matches 1 run data modify storage djzc191:hud gas_col set value "aqua"
execute if score @s djzc191.gas matches 2 run data modify storage djzc191:hud gas_col set value "red"

data modify storage djzc191:hud fm_key set value "djzc191.hud.fm.safe"
data modify storage djzc191:hud fm_fb set value "保险 [0]"
execute if score @s djzc191.firemode matches 2 run data modify storage djzc191:hud fm_key set value "djzc191.hud.fm.auto"
execute if score @s djzc191.firemode matches 2 run data modify storage djzc191:hud fm_fb set value "全自动 [2]"
execute if score @s djzc191.firemode matches 1 run data modify storage djzc191:hud fm_key set value "djzc191.hud.fm.semi"
execute if score @s djzc191.firemode matches 1 run data modify storage djzc191:hud fm_fb set value "单点 [1]"

data modify storage djzc191:hud zero_txt set value "100m"
$execute if items entity @s $(slot) *[minecraft:custom_data~{zero:1b}] run data modify storage djzc191:hud zero_txt set value "200m"
$execute if items entity @s $(slot) *[minecraft:custom_data~{zero:2b}] run data modify storage djzc191:hud zero_txt set value "300m"
$execute if items entity @s $(slot) *[minecraft:custom_data~{zero:3b}] run data modify storage djzc191:hud zero_txt set value "400m"

# 创造模式显示 ∞；生存模式低弹量(<=8)才按需浮现动态键位换弹提示
execute if entity @s[gamemode=creative] run function djzc191:dialog/show_hud_creative_macro with storage djzc191:hud
execute unless entity @s[gamemode=creative] if score @s djzc191.ammo matches 9.. run function djzc191:dialog/show_hud_macro with storage djzc191:hud
execute unless entity @s[gamemode=creative] if score @s djzc191.ammo matches ..8 run function djzc191:game/lib_keybind_build_hud_strings
execute unless entity @s[gamemode=creative] if score @s djzc191.ammo matches ..8 run function djzc191:dialog/show_hud_low_macro with storage djzc191:hud
