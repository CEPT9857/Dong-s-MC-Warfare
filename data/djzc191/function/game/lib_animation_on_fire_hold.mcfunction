# 右键动作路由：
# - QBZ-191 默认模式 (ctrl_mode != 1b)：右键边沿触发一键切换开镜/关镜（松开右键即可镜内左键开火！）
# - QBZ-191 经典模式 (ctrl_mode == 1b)：右键按住持续连射
advancement revoke @s only djzc191:holding_fire
execute unless score @s djzc191.init matches 1 run function djzc191:player/init
scoreboard players set #was_rc djzc191.tmp 0
execute if score @s djzc191.rc_tick matches 1.. run scoreboard players set #was_rc djzc191.tmp 1
scoreboard players set @s djzc191.rc_tick 3
function djzc191:game/lib_weapon_resolve_hand
execute unless data storage djzc191:hand slot run return 0
# 默认模式：仅在按下的首 tick (was_rc == 0) 切换开镜，松开右键后立即允许左键镜内开火
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{djzc191_gun:1b,ctrl_mode:0b}] if score #was_rc djzc191.tmp matches 0 run return run function djzc191:game/lib_animation_toggle_aim
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{djzc191_gun:1b,ctrl_mode:0b}] run return 0
# 交互实体左键全自动中按右键：立即停火（不误切开镜）
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{djzc191_gun:1b,ctrl_mode:2b}] if score @s djzc191.ie_auto matches 1 run scoreboard players set @s djzc191.ie_auto 0
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{djzc191_gun:1b,ctrl_mode:2b}] if score @s djzc191.ie_auto matches 0 if score #was_rc djzc191.tmp matches 0 run return run function djzc191:game/lib_animation_toggle_aim
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{djzc191_gun:1b,ctrl_mode:2b}] run return 0
# 经典模式（或副手持枪）：沿用右键持续连射
function djzc191:game/lib_keybind_build_hud_strings
data remove storage djzc191:hand ext_comp
data modify storage djzc191:hand ext_comp set from storage djzc191:hud ext_comp
function djzc191:game/lib_animation_on_fire_hold_macro with storage djzc191:hand
