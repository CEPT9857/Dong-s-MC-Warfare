scoreboard players set @s djzc191_zero 0
scoreboard players enable @s djzc191_zero
function djzc191:game/lib_weapon_resolve_hand
execute unless data storage djzc191:hand slot run return 0
function djzc191:game/lib_attachment_cycle_zero_macro with storage djzc191:hand
