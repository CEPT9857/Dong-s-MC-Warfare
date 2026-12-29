# QBZ-191 手动上膛（with storage djzc191:hand）：须解除保险且枪未上膛；@s djzc191.ch_auto=1 表示开火键触发，上膛完成自动续射
$execute if items entity @s $(slot) *[minecraft:custom_data~{firemode:0b}] at @s run playsound djzc191:weapon.qbz191.dry_fire player @s ~ ~ ~ 0.7 1.15
$execute if items entity @s $(slot) *[minecraft:custom_data~{firemode:0b}] run scoreboard players set @s djzc191.warn_cd 35
$execute if items entity @s $(slot) *[minecraft:custom_data~{firemode:0b}] run title @s actionbar {"translate":"djzc191.hud.safety_locked","fallback":"保险已锁，请先解除保险","color":"gray","bold":true}
$execute if items entity @s $(slot) *[minecraft:custom_data~{firemode:0b}] run return 0
execute if score @s djzc191.state matches 2 run return 0
execute if score @s djzc191.state matches 3 run return 0
execute if score @s djzc191.state matches 8 run return 0
execute if score @s djzc191.state matches 9..10 run return 0
$execute if items entity @s $(slot) *[minecraft:custom_data~{chambered:1b}] run return 0
$execute if items entity @s $(slot) *[minecraft:custom_data~{no_mag:1b}] at @s run playsound djzc191:weapon.qbz191.dry_fire player @s ~ ~ ~ 0.85 1.0
$execute if items entity @s $(slot) *[minecraft:custom_data~{no_mag:1b}] run scoreboard players set @s djzc191.burst_rem 0
$execute if items entity @s $(slot) *[minecraft:custom_data~{no_mag:1b}] run scoreboard players set @s djzc191.ie_auto 0
$execute if items entity @s $(slot) *[minecraft:custom_data~{no_mag:1b}] run scoreboard players set @s djzc191.warn_cd 40
$execute if items entity @s $(slot) *[minecraft:custom_data~{no_mag:1b}] run title @s actionbar {"translate":"djzc191.hud.no_mag_58","fallback":"未装填5.8mm弹匣！","color":"red","bold":true}
$execute if items entity @s $(slot) *[minecraft:custom_data~{no_mag:1b}] run return 0
# 弹匣无弹：开火键触发时沿用空仓自动换弹，状态栏点击时提示弹匣已空
execute unless entity @s[gamemode=creative] if score @s djzc191.ammo matches ..0 if score @s djzc191.ch_auto matches 1 at @s run playsound djzc191:weapon.qbz191.dry_fire player @s ~ ~ ~ 0.85 1.0
execute unless entity @s[gamemode=creative] if score @s djzc191.ammo matches ..0 if score @s djzc191.ch_auto matches 1 run function djzc191:game/lib_animation_start_reload
execute unless entity @s[gamemode=creative] if score @s djzc191.ammo matches ..0 if score @s djzc191.ch_auto matches 1 run return 0
execute unless entity @s[gamemode=creative] if score @s djzc191.ammo matches ..0 at @s run playsound djzc191:weapon.qbz191.dry_fire player @s ~ ~ ~ 0.85 1.0
execute unless entity @s[gamemode=creative] if score @s djzc191.ammo matches ..0 run scoreboard players set @s djzc191.warn_cd 40
execute unless entity @s[gamemode=creative] if score @s djzc191.ammo matches ..0 run title @s actionbar {"translate":"djzc191.hud.mag_empty","fallback":"弹匣已空 (0/30)","color":"red","bold":true}
execute unless entity @s[gamemode=creative] if score @s djzc191.ammo matches ..0 run return 0
# 枪匠台开关（ch_auto=0）：点击即写已上膛并扣弹提示，上膛动画结束只收尾
execute if score @s djzc191.ch_auto matches 0 run function djzc191:game/lib_magazine_chamber_on_macro with storage djzc191:hand
execute if score @s djzc191.ch_auto matches 0 unless entity @s[gamemode=creative] if score @s djzc191.ammo matches 1.. run scoreboard players remove @s djzc191.ammo 1
execute if score @s djzc191.ch_auto matches 0 run scoreboard players set @s djzc191.warn_cd 30
execute if score @s djzc191.ch_auto matches 0 run title @s actionbar {"translate":"djzc191.hud.chambered","fallback":"已上膛","color":"green","bold":true}
execute if score @s djzc191.ch_auto matches 0 run scoreboard players set @s djzc191.burst_rem 0
execute if score @s djzc191.ch_auto matches 0 run scoreboard players set @s djzc191.ie_auto 0
scoreboard players set @s djzc191.state 9
scoreboard players set @s djzc191.frame 1
scoreboard players set @s djzc191.aim_lock 0
scoreboard players set @s djzc191.hud_cd 45
function djzc191:game/lib_animation_clear_ads_zoom
