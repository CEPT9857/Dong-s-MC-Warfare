# 通用换弹前置（with storage djzc191:reg wpn.<id>）：扫描备用弹匣，空仓无匣时拔匣或拦截；就绪写 #rl_ready=1，被拦截写 #rl_denied=1
scoreboard players set #rl_ready djzc191.tmp 0
scoreboard players set #rl_denied djzc191.tmp 0
$execute unless entity @s[gamemode=creative] run function djzc191:game/lib_magazine_scan with storage djzc191:reg wpn.$(id)

scoreboard players set #cur_nomag djzc191.tmp 0
$execute if data storage $(context) {slot:"weapon.mainhand"} if items entity @s weapon.mainhand *[minecraft:custom_data~{no_mag:1b}] run scoreboard players set #cur_nomag djzc191.tmp 1
$execute if data storage $(context) {slot:"weapon.offhand"} if items entity @s weapon.offhand *[minecraft:custom_data~{no_mag:1b}] run scoreboard players set #cur_nomag djzc191.tmp 1

$execute unless entity @s[gamemode=creative] if score #mag_found djzc191.tmp matches 0 if score #cur_nomag djzc191.tmp matches 0 run function djzc191:game/$(detach_fn)
execute unless entity @s[gamemode=creative] if score #mag_found djzc191.tmp matches 0 if score #cur_nomag djzc191.tmp matches 0 run return 0

execute unless entity @s[gamemode=creative] if score #mag_found djzc191.tmp matches 0 at @s run playsound djzc191:weapon.qbz191.dry_fire player @s ~ ~ ~ 0.85 1.0
execute unless entity @s[gamemode=creative] if score #mag_found djzc191.tmp matches 0 run scoreboard players set @s djzc191.warn_cd 50
$execute unless entity @s[gamemode=creative] if score #mag_found djzc191.tmp matches 0 run title @s actionbar {"translate":"$(no_mag_key)","fallback":"$(no_mag_fb)","color":"red","bold":true}
execute unless entity @s[gamemode=creative] if score #mag_found djzc191.tmp matches 0 run scoreboard players set #rl_denied djzc191.tmp 1
execute unless entity @s[gamemode=creative] if score #mag_found djzc191.tmp matches 0 run return 0
scoreboard players set #rl_ready djzc191.tmp 1
