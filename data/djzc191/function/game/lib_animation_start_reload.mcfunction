scoreboard players set @s djzc191.hud_cd 45
# 启动换弹动作：有备用弹匣则换弹；无备用弹匣但枪上有弹匣时直接拔下弹匣并授予「要不还是装回去吧」
execute if score @s djzc191.state matches 2 run return 0
function djzc191:game/lib_weapon_resolve_hand
execute unless data storage djzc191:hand slot run return 0
execute unless entity @s[gamemode=creative] run function djzc191:game/lib_magazine_scan with storage djzc191:reg wpn.qbz191

# 检查枪身当前是否已处于无弹匣状态
scoreboard players set #cur_nomag djzc191.tmp 0
execute if data storage djzc191:hand {slot:"weapon.mainhand"} if items entity @s weapon.mainhand *[minecraft:custom_data~{no_mag:1b}] run scoreboard players set #cur_nomag djzc191.tmp 1
execute if data storage djzc191:hand {slot:"weapon.offhand"} if items entity @s weapon.offhand *[minecraft:custom_data~{no_mag:1b}] run scoreboard players set #cur_nomag djzc191.tmp 1

# 无备用弹匣 + 枪上有弹匣 => 直接拔下弹匣
execute unless entity @s[gamemode=creative] if score #mag_found djzc191.tmp matches 0 if score #cur_nomag djzc191.tmp matches 0 run return run function djzc191:game/lib_magazine_detach_only_191

# 无备用弹匣 + 枪上本来就没弹匣 => 拦截提示
execute unless entity @s[gamemode=creative] if score #mag_found djzc191.tmp matches 0 at @s run playsound djzc191:weapon.qbz191.dry_fire player @s ~ ~ ~ 0.85 1.0
execute unless entity @s[gamemode=creative] if score #mag_found djzc191.tmp matches 0 run scoreboard players set @s djzc191.warn_cd 50
execute unless entity @s[gamemode=creative] if score #mag_found djzc191.tmp matches 0 run title @s actionbar {"translate":"djzc191.hud.no_mag","fallback":"无可用5.8mm弹匣","color":"red","bold":true}
execute unless entity @s[gamemode=creative] if score #mag_found djzc191.tmp matches 0 run advancement grant @s only djzc191:dry_click
execute unless entity @s[gamemode=creative] if score #mag_found djzc191.tmp matches 0 run return 0

scoreboard players set @s djzc191.state 2
scoreboard players set @s djzc191.frame 1
scoreboard players set @s djzc191.burst_rem 0
scoreboard players set @s djzc191.ie_auto 0
scoreboard players set @s djzc191.aim_lock 0
function djzc191:game/lib_animation_clear_ads_zoom
