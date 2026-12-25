scoreboard players set @s djzc191_supp 0
scoreboard players enable @s djzc191_supp
function djzc191:game/lib_weapon_resolve_hand
execute unless data storage djzc191:hand slot run return 0
function djzc191:game/lib_attachment_toggle_supp_macro with storage djzc191:hand
