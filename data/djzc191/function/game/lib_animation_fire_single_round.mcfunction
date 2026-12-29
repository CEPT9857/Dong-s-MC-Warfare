# 阵亡兜底：死亡界面期间玩家仍在@a中且主手仍持枪，任何未及早退的开火路径一律拦截
execute store result score #djzc191_hp djzc191.tmp run data get entity @s Health 1000
execute if score #djzc191_hp djzc191.tmp matches ..0 run return 0
scoreboard players set @s djzc191.hud_cd 45
# 未上膛：开火键先上膛（ch_auto=1 上膛完成后自动续射这一发）；已上膛直接进入击发流程
scoreboard players set @s djzc191.ch_auto 1
$execute unless items entity @s $(slot) *[minecraft:custom_data~{chambered:1b}] run function djzc191:game/lib_animation_start_chamber with storage djzc191:hand
execute unless score @s djzc191.state matches 9 run scoreboard players set @s djzc191.ch_auto 0
$execute unless items entity @s $(slot) *[minecraft:custom_data~{chambered:1b}] run return 0
# 单发开火管线：击发膛内弹并由弹匣自动续弹维持上膛（弹药计分板为弹匣余弹，最后一发打出后膛空挂机），播开火帧、更新射速冷却、放声放烟并接入djzc555真实弹道伤害
execute unless entity @s[gamemode=creative] if score @s djzc191.ammo matches ..0 run function djzc191:game/lib_magazine_chamber_off_macro with storage djzc191:hand
execute unless entity @s[gamemode=creative] if score @s djzc191.ammo matches 1.. run scoreboard players remove @s djzc191.ammo 1
execute if score @s djzc191.burst_rem matches 1.. run scoreboard players remove @s djzc191.burst_rem 1
scoreboard players add @s djzc191.parity 1
execute if score @s djzc191.parity matches 2.. run scoreboard players set @s djzc191.parity 0
execute if score @s djzc191.aim_lock matches 1 run scoreboard players set @s djzc191.state 6
execute unless score @s djzc191.aim_lock matches 1 run scoreboard players set @s djzc191.state 1
scoreboard players set @s djzc191.frame 2
$execute if score @s djzc191.state matches 1 if score @s djzc191.gas matches 0 if score @s djzc191.parity matches 0 run item modify entity @s $(slot) djzc191:frame/fire_01a
$execute if score @s djzc191.state matches 1 if score @s djzc191.gas matches 0 if score @s djzc191.parity matches 1 run item modify entity @s $(slot) djzc191:frame/fire_01b
$execute if score @s djzc191.state matches 6 if score @s djzc191.gas matches 0 if score @s djzc191.parity matches 0 run item modify entity @s $(slot) djzc191:frame/aim_fire_01a
$execute if score @s djzc191.state matches 6 if score @s djzc191.gas matches 0 if score @s djzc191.parity matches 1 run item modify entity @s $(slot) djzc191:frame/aim_fire_01b
$execute if score @s djzc191.state matches 1 if score @s djzc191.gas matches 1 run item modify entity @s $(slot) djzc191:frame/fire_semi_01
$execute if score @s djzc191.state matches 6 if score @s djzc191.gas matches 1 run item modify entity @s $(slot) djzc191:frame/aim_fire_semi_01
$execute if score @s djzc191.state matches 1 if score @s djzc191.gas matches 2 if score @s djzc191.parity matches 0 run item modify entity @s $(slot) djzc191:frame/fire_hi_01a
$execute if score @s djzc191.state matches 1 if score @s djzc191.gas matches 2 if score @s djzc191.parity matches 1 run item modify entity @s $(slot) djzc191:frame/fire_hi_01b
$execute if score @s djzc191.state matches 6 if score @s djzc191.gas matches 2 if score @s djzc191.parity matches 0 run item modify entity @s $(slot) djzc191:frame/aim_fire_hi_01a
$execute if score @s djzc191.state matches 6 if score @s djzc191.gas matches 2 if score @s djzc191.parity matches 1 run item modify entity @s $(slot) djzc191:frame/aim_fire_hi_01b
execute if score @s djzc191.gas matches 0 run function djzc191:game/lib_animation_rpm_step_750
execute if score @s djzc191.gas matches 1 run scoreboard players set @s djzc191.semi_lock 1
execute if score @s djzc191.gas matches 1 run scoreboard players set @s djzc191.rpm_cd 2
execute if score @s djzc191.gas matches 2 run function djzc191:game/lib_animation_rpm_step_800
execute if score @s djzc191.firemode matches 1 run scoreboard players set @s djzc191.semi_lock 1
$execute at @s if items entity @s $(slot) *[minecraft:custom_data~{suppressor:1b}] run playsound djzc191:weapon.qbz191.fire_suppressed player @a ~ ~ ~ 0.9 1.0
$execute at @s unless items entity @s $(slot) *[minecraft:custom_data~{suppressor:1b}] run playsound djzc191:weapon.qbz191.fire player @a ~ ~ ~ 1.0 1.0
execute at @s run function djzc191:game/lib_combat_fire_ballistics
function djzc191:game/lib_combat_apply_recoil with storage djzc191:hand

# 成就：左右手双持 QBZ-191 与 QBU-201 开火
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{djzc191_gun:1b}] if items entity @s weapon.offhand *[minecraft:custom_data~{djzc191_qbu201:1b}] run advancement grant @s only djzc191:dual_wield_fire
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{djzc191_qbu201:1b}] if items entity @s weapon.offhand *[minecraft:custom_data~{djzc191_gun:1b}] run advancement grant @s only djzc191:dual_wield_fire
