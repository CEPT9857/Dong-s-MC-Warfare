advancement revoke @s only djzc191:holding_qbu201_scope
function djzc191:game/lib_weapon_resolve_hand
execute unless data storage djzc191:q201_hand slot run return 0
scoreboard players set @s djzc191.q201_scoping 3
scoreboard players set @s djzc191.hud_cd 15
execute if score @s djzc191.q201_ins matches 1.. run scoreboard players set @s djzc191.q201_ins 0
