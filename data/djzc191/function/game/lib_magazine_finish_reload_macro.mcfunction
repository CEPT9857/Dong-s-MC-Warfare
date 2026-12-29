# 通用换弹落定（with storage djzc191:reg wpn.<id>）：创造补满、空仓装匣、旧匣返还与余弹继承
scoreboard players set @s djzc191.hud_cd 45
function djzc191:game/lib_weapon_resolve_hand
$execute if entity @s[gamemode=creative] run scoreboard players set @s $(ammo_objective) $(mag_size)
$execute if entity @s[gamemode=creative] if data storage $(context) slot run function djzc191:game/$(nomag_off) with storage $(context)
execute if entity @s[gamemode=creative] run return 0

$function djzc191:game/lib_magazine_scan with storage djzc191:reg wpn.$(id)
execute if score #mag_found djzc191.tmp matches 0 run scoreboard players set @s djzc191.warn_cd 50
execute if score #mag_found djzc191.tmp matches 0 run title @s actionbar {"translate":"djzc191.hud.reload_aborted","fallback":"换弹中断：无可用弹匣","color":"red","bold":true}
execute if score #mag_found djzc191.tmp matches 0 run return 0

scoreboard players set #cur_nomag djzc191.tmp 0
$execute if data storage $(context) {slot:"weapon.mainhand"} if items entity @s weapon.mainhand *[minecraft:custom_data~{no_mag:1b}] run scoreboard players set #cur_nomag djzc191.tmp 1
$execute if data storage $(context) {slot:"weapon.offhand"} if items entity @s weapon.offhand *[minecraft:custom_data~{no_mag:1b}] run scoreboard players set #cur_nomag djzc191.tmp 1

execute if score #cur_nomag djzc191.tmp matches 1 run function djzc191:game/lib_magazine_consume_slot with storage djzc191:mag
$execute if score #cur_nomag djzc191.tmp matches 1 run scoreboard players operation @s $(ammo_objective) = #mag_best_rem djzc191.tmp
$execute if score #cur_nomag djzc191.tmp matches 1 if data storage $(context) slot run function djzc191:game/$(nomag_off) with storage $(context)
execute if score #cur_nomag djzc191.tmp matches 1 run return 0

$scoreboard players operation #old_ammo djzc191.tmp = @s $(ammo_objective)
execute if score #old_ammo djzc191.tmp matches ..-1 run scoreboard players set #old_ammo djzc191.tmp 0
$execute if score #old_ammo djzc191.tmp matches $(mag_size).. run scoreboard players set #old_ammo djzc191.tmp $(mag_size)
$scoreboard players set #old_dmg djzc191.tmp $(mag_size)
scoreboard players operation #old_dmg djzc191.tmp -= #old_ammo djzc191.tmp
$data modify storage djzc191:mag cal set value $(cal_id)
execute store result storage djzc191:mag old_dmg int 1 run scoreboard players get #old_dmg djzc191.tmp
execute store result storage djzc191:mag old_ammo int 1 run scoreboard players get #old_ammo djzc191.tmp

function djzc191:game/lib_magazine_swap_partial with storage djzc191:mag
$scoreboard players operation @s $(ammo_objective) = #mag_best_rem djzc191.tmp
