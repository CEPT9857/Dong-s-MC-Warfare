scoreboard players set @s djzc191.hud_cd 45
scoreboard players set @s djzc191.gas 0
$execute if items entity @s $(slot) *[minecraft:custom_data~{gas:1b}] run scoreboard players set @s djzc191.gas 1
$execute if items entity @s $(slot) *[minecraft:custom_data~{gas:2b}] run scoreboard players set @s djzc191.gas 2
scoreboard players set @s djzc191.firemode 0
$execute if items entity @s $(slot) *[minecraft:custom_data~{firemode:1b}] run scoreboard players set @s djzc191.firemode 1
$execute if items entity @s $(slot) *[minecraft:custom_data~{firemode:2b}] run scoreboard players set @s djzc191.firemode 2
$execute if items entity @s $(slot) *[minecraft:custom_data~{bayonet:1b}] run function djzc191:game/lib_animation_bayonet_fire_block
$execute if items entity @s $(slot) *[minecraft:custom_data~{bayonet:1b}] run return 0
execute if score @s djzc191.state matches 2 run return 0
execute if score @s djzc191.state matches 8 run return 0
execute if score @s djzc191.state matches 9..10 run return 0
# 0档保险：闭锁禁射并提示
execute if score @s djzc191.firemode matches 0 if score @s djzc191.semi_lock matches 0 at @s run playsound djzc191:weapon.qbz191.dry_fire player @s ~ ~ ~ 0.7 1.15
execute if score @s djzc191.firemode matches 0 if score @s djzc191.semi_lock matches 0 run scoreboard players set @s djzc191.warn_cd 35
$execute if score @s djzc191.firemode matches 0 if score @s djzc191.semi_lock matches 0 run title @s actionbar {"translate":"djzc191.hud.safety_on","fallback":"保险已锁[%1$s]","color":"gray","bold":true,"with":[$(ext_comp)]}
execute if score @s djzc191.firemode matches 0 if score @s djzc191.semi_lock matches 0 run advancement grant @s only djzc191:safety_first
execute if score @s djzc191.firemode matches 0 run scoreboard players set @s djzc191.semi_lock 1
execute if score @s djzc191.firemode matches 0 run return 0
# 闭气或1档单发：每次扣动仅击发一发
execute if score @s djzc191.gas matches 1 if score @s djzc191.semi_lock matches 1 run return 0
execute if score @s djzc191.firemode matches 1 if score @s djzc191.semi_lock matches 1 run return 0
execute if score @s djzc191.rpm_cd matches ..0 run function djzc191:game/lib_animation_fire_single_round with storage djzc191:hand
