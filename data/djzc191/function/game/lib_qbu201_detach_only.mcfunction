# 无备用 12.7mm 弹匣时直接从 QBU-201 拔下当前弹匣
function djzc191:game/lib_weapon_resolve_hand
execute unless data storage djzc191:q201_hand slot run return 0
scoreboard players operation #old_ammo djzc191.tmp = @s djzc191.q201_ammo
execute if score #old_ammo djzc191.tmp matches ..-1 run scoreboard players set #old_ammo djzc191.tmp 0
execute if score #old_ammo djzc191.tmp matches 6.. run scoreboard players set #old_ammo djzc191.tmp 5
scoreboard players set #old_dmg djzc191.tmp 5
scoreboard players operation #old_dmg djzc191.tmp -= #old_ammo djzc191.tmp
execute store result storage djzc191:mag old_dmg int 1 run scoreboard players get #old_dmg djzc191.tmp
execute store result storage djzc191:mag old_ammo int 1 run scoreboard players get #old_ammo djzc191.tmp
data modify storage djzc191:mag cal set value 127
function djzc191:game/lib_magazine_give_detached with storage djzc191:mag
scoreboard players set @s djzc191.q201_ammo 0
function djzc191:game/lib_qbu201_set_nomag_on with storage djzc191:q201_hand
execute at @s run playsound djzc191:weapon.qbu201.mag_out player @s ~ ~ ~ 0.85 1.0
scoreboard players set @s djzc191.warn_cd 45
title @s actionbar {"translate":"djzc191.hud.detach_127","fallback":"已拔下12.7mm弹匣（当前枪内无弹匣）","color":"gold","bold":true}
advancement grant @s only djzc191:put_it_back
