scoreboard players set @s djzc191_bayo 0
scoreboard players enable @s djzc191_bayo
function djzc191:game/lib_weapon_resolve_hand
execute unless data storage djzc191:hand slot run return 0
function djzc191:game/lib_attachment_toggle_bayo_macro with storage djzc191:hand
