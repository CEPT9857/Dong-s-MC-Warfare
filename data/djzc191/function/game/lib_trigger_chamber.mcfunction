# QBZ-191 枪匠台膛内布尔开关触发器（1=切换上膛/退膛）：解析持握后按当前膛内状态立即切换上膛/退膛并刷新枪匠台
scoreboard players operation #ch_cmd djzc191.tmp = @s djzc191_chamber
scoreboard players set @s djzc191_chamber 0
scoreboard players enable @s djzc191_chamber
execute unless score #ch_cmd djzc191.tmp matches 1 run return 0
function djzc191:game/lib_weapon_resolve_hand
execute unless data storage djzc191:hand slot run return 0
function djzc191:game/lib_animation_toggle_chamber_macro with storage djzc191:hand
function djzc191:dialog/gunsmith_router
