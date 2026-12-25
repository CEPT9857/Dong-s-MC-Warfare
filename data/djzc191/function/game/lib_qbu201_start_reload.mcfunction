# QBU-201 5发弹匣换弹启动（支持主手/副手；无备用弹匣且枪上有弹匣时直接拔下弹匣）
scoreboard players set @s djzc191.hud_cd 55
execute if score @s djzc191.q201_rel matches 1.. run return 0
execute if score @s djzc191.q201_bolt matches 1.. run return 0
function djzc191:game/lib_weapon_resolve_hand
execute unless data storage djzc191:q201_hand slot run return 0
scoreboard players set @s djzc191.q201_ins 0
execute unless entity @s[gamemode=creative] run function djzc191:game/lib_magazine_scan with storage djzc191:reg wpn.qbu201

scoreboard players set #cur201_nomag djzc191.tmp 0
execute if data storage djzc191:q201_hand {slot:"weapon.mainhand"} if items entity @s weapon.mainhand *[minecraft:custom_data~{no_mag:1b}] run scoreboard players set #cur201_nomag djzc191.tmp 1
execute if data storage djzc191:q201_hand {slot:"weapon.offhand"} if items entity @s weapon.offhand *[minecraft:custom_data~{no_mag:1b}] run scoreboard players set #cur201_nomag djzc191.tmp 1

execute unless entity @s[gamemode=creative] if score #mag_found djzc191.tmp matches 0 if score #cur201_nomag djzc191.tmp matches 0 run return run function djzc191:game/lib_qbu201_detach_only

execute unless entity @s[gamemode=creative] if score #mag_found djzc191.tmp matches 0 at @s run playsound djzc191:weapon.qbz191.dry_fire player @s ~ ~ ~ 0.85 1.0
execute unless entity @s[gamemode=creative] if score #mag_found djzc191.tmp matches 0 run scoreboard players set @s djzc191.warn_cd 50
execute unless entity @s[gamemode=creative] if score #mag_found djzc191.tmp matches 0 run title @s actionbar {"translate":"djzc191.hud.q201_no_mag","fallback":"无可用12.7mm弹匣","color":"red","bold":true}
execute unless entity @s[gamemode=creative] if score #mag_found djzc191.tmp matches 0 run return 0

scoreboard players set @s djzc191.q201_rel 1
function djzc191:game/lib_qbu201_start_reload_frame with storage djzc191:q201_hand
