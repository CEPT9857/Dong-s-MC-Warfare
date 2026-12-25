# QBU-201 裸导轨右键持续瞄准回调（支持主手与副手）
advancement revoke @s only djzc191:holding_qbu201_rail
function djzc191:game/lib_weapon_resolve_hand
execute unless data storage djzc191:q201_hand slot run return 0
scoreboard players set @s djzc191.q201_rail_ads 3
scoreboard players set @s djzc191.q201_ins 0
