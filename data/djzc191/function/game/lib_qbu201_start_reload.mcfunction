# QBU-201 5发弹匣换弹启动（支持主手/副手；无备用弹匣且枪上有弹匣时直接拔下弹匣）
scoreboard players set @s djzc191.hud_cd 55
execute if score @s djzc191.q201_rel matches 1.. run return 0
execute if score @s djzc191.q201_bolt matches 1.. run return 0
function djzc191:game/lib_weapon_resolve_hand
execute unless data storage djzc191:q201_hand slot run return 0
scoreboard players set @s djzc191.q201_ins 0
function djzc191:game/lib_magazine_begin_reload_macro with storage djzc191:reg wpn.qbu201
execute unless score #rl_ready djzc191.tmp matches 1 run return 0

scoreboard players set @s djzc191.q201_rel 1
function djzc191:game/lib_qbu201_start_reload_frame with storage djzc191:q201_hand
