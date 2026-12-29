# 通用拔弹匣（with storage djzc191:reg wpn.<id>）：无备用弹匣时拔下当前弹匣，留下无弹匣空枪并返还拆下的弹匣
function djzc191:game/lib_weapon_resolve_hand
$execute unless data storage $(context) slot run return 0
$scoreboard players operation #old_ammo djzc191.tmp = @s $(ammo_objective)
execute if score #old_ammo djzc191.tmp matches ..-1 run scoreboard players set #old_ammo djzc191.tmp 0
$execute if score #old_ammo djzc191.tmp matches $(mag_size).. run scoreboard players set #old_ammo djzc191.tmp $(mag_size)
$scoreboard players set #old_dmg djzc191.tmp $(mag_size)
scoreboard players operation #old_dmg djzc191.tmp -= #old_ammo djzc191.tmp
execute store result storage djzc191:mag old_dmg int 1 run scoreboard players get #old_dmg djzc191.tmp
execute store result storage djzc191:mag old_ammo int 1 run scoreboard players get #old_ammo djzc191.tmp
$data modify storage djzc191:mag cal set value $(cal_id)
function djzc191:game/lib_magazine_give_detached with storage djzc191:mag
$scoreboard players set @s $(ammo_objective) 0
$function djzc191:game/$(nomag_on) with storage $(context)
$execute at @s run playsound $(detach_sound) player @s ~ ~ ~ 0.85 1.0
scoreboard players set @s djzc191.warn_cd 45
$title @s actionbar {"translate":"$(detach_key)","fallback":"$(detach_fb)","color":"gold","bold":true}
advancement grant @s only djzc191:put_it_back
