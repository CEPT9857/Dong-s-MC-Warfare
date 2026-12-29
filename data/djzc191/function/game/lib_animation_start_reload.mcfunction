scoreboard players set @s djzc191.hud_cd 45
# 启动换弹动作：有备用弹匣则换弹；无备用弹匣但枪上有弹匣时直接拔下弹匣并授予「要不还是装回去吧」
execute if score @s djzc191.state matches 2 run return 0
execute if score @s djzc191.state matches 9..10 run return 0
function djzc191:game/lib_weapon_resolve_hand
execute unless data storage djzc191:hand slot run return 0
function djzc191:game/lib_magazine_begin_reload_macro with storage djzc191:reg wpn.qbz191
execute if score #rl_denied djzc191.tmp matches 1 run advancement grant @s only djzc191:dry_click
execute unless score #rl_ready djzc191.tmp matches 1 run return 0

scoreboard players set @s djzc191.state 2
scoreboard players set @s djzc191.frame 1
scoreboard players set @s djzc191.burst_rem 0
scoreboard players set @s djzc191.ie_auto 0
scoreboard players set @s djzc191.aim_lock 0
function djzc191:game/lib_animation_clear_ads_zoom
