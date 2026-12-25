# QBU-201 智能加热瞄具 8×–16× 变焦旋钮触发器
scoreboard players operation #q201_zm djzc191.tmp = @s djzc191_q201_zm
scoreboard players set @s djzc191_q201_zm 0
scoreboard players enable @s djzc191_q201_zm
execute unless score #q201_zm djzc191.tmp matches 8..16 run return 0
function djzc191:game/lib_weapon_resolve_hand
execute unless data storage djzc191:q201_hand slot run return 0
data modify storage djzc191:q201_zm_args slot set from storage djzc191:q201_hand slot
execute store result storage djzc191:q201_zm_args zm_val int 1 run scoreboard players get #q201_zm djzc191.tmp
function djzc191:game/lib_qbu201_set_zoom_x_macro with storage djzc191:q201_zm_args
execute at @s run playsound djzc191:weapon.qbu201.zero_click player @s ~ ~ ~ 0.85 1.15
scoreboard players set @s djzc191.hud_cd 40
