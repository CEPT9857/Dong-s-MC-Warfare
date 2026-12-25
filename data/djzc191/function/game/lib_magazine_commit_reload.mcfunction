# 换弹完成（第31帧）：若原枪无弹匣(no_mag:1b)则直接装入新弹匣并恢复模型；否则原地交换返还旧弹匣
scoreboard players set @s djzc191.hud_cd 45
function djzc191:game/lib_weapon_resolve_hand
execute if entity @s[gamemode=creative] run scoreboard players set @s djzc191.ammo 30
execute if entity @s[gamemode=creative] run function djzc191:game/lib_magazine_clear_qbz_nomag
execute if entity @s[gamemode=creative] run return 0

function djzc191:game/lib_magazine_scan with storage djzc191:reg wpn.qbz191
execute if score #mag_found djzc191.tmp matches 0 run scoreboard players set @s djzc191.warn_cd 50
execute if score #mag_found djzc191.tmp matches 0 run title @s actionbar {"translate":"djzc191.hud.reload_aborted","fallback":"换弹中断：无可用弹匣","color":"red","bold":true}
execute if score #mag_found djzc191.tmp matches 0 run return 0

scoreboard players set #cur_nomag djzc191.tmp 0
execute if data storage djzc191:hand {slot:"weapon.mainhand"} if items entity @s weapon.mainhand *[minecraft:custom_data~{no_mag:1b}] run scoreboard players set #cur_nomag djzc191.tmp 1
execute if data storage djzc191:hand {slot:"weapon.offhand"} if items entity @s weapon.offhand *[minecraft:custom_data~{no_mag:1b}] run scoreboard players set #cur_nomag djzc191.tmp 1

# 若原枪无弹匣，仅消耗备用弹匣槽位并装上弹匣（绝不凭空多造旧弹匣）
execute if score #cur_nomag djzc191.tmp matches 1 run function djzc191:game/lib_magazine_consume_slot with storage djzc191:mag
execute if score #cur_nomag djzc191.tmp matches 1 run scoreboard players operation @s djzc191.ammo = #mag_best_rem djzc191.tmp
execute if score #cur_nomag djzc191.tmp matches 1 run function djzc191:game/lib_magazine_clear_qbz_nomag
execute if score #cur_nomag djzc191.tmp matches 1 run return 0

scoreboard players operation #old_ammo djzc191.tmp = @s djzc191.ammo
execute if score #old_ammo djzc191.tmp matches ..-1 run scoreboard players set #old_ammo djzc191.tmp 0
execute if score #old_ammo djzc191.tmp matches 31.. run scoreboard players set #old_ammo djzc191.tmp 30
scoreboard players set #old_dmg djzc191.tmp 30
scoreboard players operation #old_dmg djzc191.tmp -= #old_ammo djzc191.tmp
execute store result storage djzc191:mag old_dmg int 1 run scoreboard players get #old_dmg djzc191.tmp
execute store result storage djzc191:mag old_ammo int 1 run scoreboard players get #old_ammo djzc191.tmp
data modify storage djzc191:mag cal set value 58

function djzc191:game/lib_magazine_swap_partial with storage djzc191:mag
scoreboard players operation @s djzc191.ammo = #mag_best_rem djzc191.tmp
