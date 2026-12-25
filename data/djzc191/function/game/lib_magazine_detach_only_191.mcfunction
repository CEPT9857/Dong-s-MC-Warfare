# 无备用弹匣时直接从 QBZ-191 拔下当前弹匣，留下无弹匣空枪与拆下的弹匣
function djzc191:game/lib_weapon_resolve_hand
execute unless data storage djzc191:hand slot run return 0
scoreboard players operation #old_ammo djzc191.tmp = @s djzc191.ammo
execute if score #old_ammo djzc191.tmp matches ..-1 run scoreboard players set #old_ammo djzc191.tmp 0
execute if score #old_ammo djzc191.tmp matches 31.. run scoreboard players set #old_ammo djzc191.tmp 30
scoreboard players set #old_dmg djzc191.tmp 30
scoreboard players operation #old_dmg djzc191.tmp -= #old_ammo djzc191.tmp
execute store result storage djzc191:mag old_dmg int 1 run scoreboard players get #old_dmg djzc191.tmp
execute store result storage djzc191:mag old_ammo int 1 run scoreboard players get #old_ammo djzc191.tmp
data modify storage djzc191:mag cal set value 58
function djzc191:game/lib_magazine_give_detached with storage djzc191:mag
scoreboard players set @s djzc191.ammo 0

data modify storage djzc191:qbz_nm_args slot set from storage djzc191:hand slot
execute if data storage djzc191:hand {slot:"weapon.mainhand"} run data modify storage djzc191:qbz_nm_args nbt_path set value "SelectedItem"
execute if data storage djzc191:hand {slot:"weapon.offhand"} run data modify storage djzc191:qbz_nm_args nbt_path set value "equipment.offhand"
data modify storage djzc191:qbz_nm_args nm_byte set value 1
data modify storage djzc191:qbz_nm_args nm_bool set value "true"
function djzc191:game/lib_magazine_sync_qbz_nomag_macro with storage djzc191:qbz_nm_args

execute at @s run playsound djzc191:weapon.qbz191.reload.mag_out player @s ~ ~ ~ 0.85 1.0
scoreboard players set @s djzc191.warn_cd 45
title @s actionbar {"translate":"djzc191.hud.detach_58","fallback":"已拔下5.8mm弹匣（当前枪内无弹匣）","color":"gold","bold":true}
advancement grant @s only djzc191:put_it_back
