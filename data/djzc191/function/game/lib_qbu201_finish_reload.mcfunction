# 完成 QBU-201 5发弹匣换弹（支持主手/副手及 no_mag:1b 装回弹匣）
scoreboard players set @s djzc191.hud_cd 45
function djzc191:game/lib_weapon_resolve_hand
execute if entity @s[gamemode=creative] run scoreboard players set @s djzc191.q201_ammo 5
execute if entity @s[gamemode=creative] if data storage djzc191:q201_hand slot run function djzc191:game/lib_qbu201_set_nomag_off with storage djzc191:q201_hand
execute if entity @s[gamemode=creative] run return 0

function djzc191:game/lib_magazine_scan with storage djzc191:reg wpn.qbu201
execute if score #mag_found djzc191.tmp matches 0 run scoreboard players set @s djzc191.warn_cd 50
execute if score #mag_found djzc191.tmp matches 0 run title @s actionbar {"translate":"djzc191.hud.reload_aborted","fallback":"换弹中断：无可用弹匣","color":"red","bold":true}
execute if score #mag_found djzc191.tmp matches 0 run return 0

scoreboard players set #cur201_nomag djzc191.tmp 0
execute if data storage djzc191:q201_hand {slot:"weapon.mainhand"} if items entity @s weapon.mainhand *[minecraft:custom_data~{no_mag:1b}] run scoreboard players set #cur201_nomag djzc191.tmp 1
execute if data storage djzc191:q201_hand {slot:"weapon.offhand"} if items entity @s weapon.offhand *[minecraft:custom_data~{no_mag:1b}] run scoreboard players set #cur201_nomag djzc191.tmp 1

execute if score #cur201_nomag djzc191.tmp matches 1 run function djzc191:game/lib_magazine_consume_slot with storage djzc191:mag
execute if score #cur201_nomag djzc191.tmp matches 1 run scoreboard players operation @s djzc191.q201_ammo = #mag_best_rem djzc191.tmp
execute if score #cur201_nomag djzc191.tmp matches 1 if data storage djzc191:q201_hand slot run function djzc191:game/lib_qbu201_set_nomag_off with storage djzc191:q201_hand
execute if score #cur201_nomag djzc191.tmp matches 1 run return 0

scoreboard players operation #old_ammo djzc191.tmp = @s djzc191.q201_ammo
execute if score #old_ammo djzc191.tmp matches ..-1 run scoreboard players set #old_ammo djzc191.tmp 0
execute if score #old_ammo djzc191.tmp matches 6.. run scoreboard players set #old_ammo djzc191.tmp 5
scoreboard players set #old_dmg djzc191.tmp 5
scoreboard players operation #old_dmg djzc191.tmp -= #old_ammo djzc191.tmp
data modify storage djzc191:mag cal set value 127
execute store result storage djzc191:mag old_dmg int 1 run scoreboard players get #old_dmg djzc191.tmp
execute store result storage djzc191:mag old_ammo int 1 run scoreboard players get #old_ammo djzc191.tmp

function djzc191:game/lib_magazine_swap_partial with storage djzc191:mag
scoreboard players operation @s djzc191.q201_ammo = #mag_best_rem djzc191.tmp
