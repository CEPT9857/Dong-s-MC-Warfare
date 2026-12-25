scoreboard players operation @s djzc191.tmp = @s djzc191_apply
scoreboard players set @s djzc191_apply 0
scoreboard players enable @s djzc191_apply
function djzc191:game/lib_weapon_resolve_hand
execute unless data storage djzc191:hand slot run return 0
function djzc191:game/lib_attachment_apply_macro with storage djzc191:hand
