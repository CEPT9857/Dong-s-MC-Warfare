scoreboard players set @s djzc191_scope 0
scoreboard players enable @s djzc191_scope
function djzc191:game/lib_weapon_resolve_hand
execute unless data storage djzc191:hand slot run return 0
function djzc191:game/lib_attachment_toggle_scope_macro with storage djzc191:hand
