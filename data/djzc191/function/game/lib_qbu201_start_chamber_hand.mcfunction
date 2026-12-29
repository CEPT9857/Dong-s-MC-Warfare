# QBU-201 手动上膛（with storage djzc191:q201_hand）：须解除保险、枪托展开且弹匣有弹；枪匠台开关（ch_ui=1）点击即上膛，开火键触发（ch_ui=0）播放 32 帧拉栓动画并于结束时上膛
execute if score @s djzc191.q201_rel matches 1.. run return 0
execute if score @s djzc191.q201_bolt matches 1.. run return 0
execute if score @s djzc191.q201_ins matches 1.. run return 0
$execute if items entity @s $(slot) *[minecraft:custom_data~{safety:1b}] at @s run playsound djzc191:weapon.qbu201.dry_fire player @s ~ ~ ~ 0.75 1.15
$execute if items entity @s $(slot) *[minecraft:custom_data~{safety:1b}] run scoreboard players set @s djzc191.warn_cd 35
$execute if items entity @s $(slot) *[minecraft:custom_data~{safety:1b}] run title @s actionbar {"translate":"djzc191.hud.safety_locked","fallback":"保险已锁，请先解除保险","color":"gray","bold":true}
$execute if items entity @s $(slot) *[minecraft:custom_data~{safety:1b}] run return 0
$execute if items entity @s $(slot) *[minecraft:custom_data~{chambered:1b}] run return 0
$execute if items entity @s $(slot) *[minecraft:custom_data~{stock_fold:1b}] at @s run playsound djzc191:weapon.qbu201.dry_fire player @s ~ ~ ~ 0.65 1.15
$execute if items entity @s $(slot) *[minecraft:custom_data~{stock_fold:1b}] run scoreboard players set @s djzc191.warn_cd 35
$execute if items entity @s $(slot) *[minecraft:custom_data~{stock_fold:1b}] run title @s actionbar {"translate":"djzc191.hud.bolt_stock_blocked","fallback":"枪栓被折叠的枪托挡住了","color":"red","bold":true}
$execute if items entity @s $(slot) *[minecraft:custom_data~{stock_fold:1b}] run advancement grant @s only djzc191:folded_bolt_blocked
$execute if items entity @s $(slot) *[minecraft:custom_data~{stock_fold:1b}] run return 0
$execute if items entity @s $(slot) *[minecraft:custom_data~{no_mag:1b}] at @s run playsound djzc191:weapon.qbu201.dry_fire player @s ~ ~ ~ 0.85 0.9
$execute if items entity @s $(slot) *[minecraft:custom_data~{no_mag:1b}] run scoreboard players set @s djzc191.warn_cd 40
$execute if items entity @s $(slot) *[minecraft:custom_data~{no_mag:1b}] run title @s actionbar {"translate":"djzc191.hud.no_mag_127","fallback":"未装填12.7mm弹匣！","color":"red","bold":true}
$execute if items entity @s $(slot) *[minecraft:custom_data~{no_mag:1b}] run return 0
execute unless entity @s[gamemode=creative] if score @s djzc191.q201_ammo matches ..0 at @s run playsound djzc191:weapon.qbu201.dry_fire player @s ~ ~ ~ 0.85 0.9
execute unless entity @s[gamemode=creative] if score @s djzc191.q201_ammo matches ..0 run scoreboard players set @s djzc191.warn_cd 40
execute unless entity @s[gamemode=creative] if score @s djzc191.q201_ammo matches ..0 run title @s actionbar {"translate":"djzc191.hud.q201_mag_empty","fallback":"12.7mm弹匣已空 (0/5)","color":"red","bold":true}
execute unless entity @s[gamemode=creative] if score @s djzc191.q201_ammo matches ..0 run return 0
# 枪匠台开关（ch_ui=1）：点击即写已上膛并扣弹提示，拉栓动画结束只收尾
execute if score @s djzc191.ch_ui matches 1 unless entity @s[gamemode=creative] if score @s djzc191.q201_ammo matches 1.. run function djzc191:game/lib_qbu201_bolt_feed
execute if score @s djzc191.ch_ui matches 1 if entity @s[gamemode=creative] run function djzc191:game/lib_qbu201_set_chambered_on with storage djzc191:q201_hand
$execute if score @s djzc191.ch_ui matches 1 if items entity @s $(slot) *[minecraft:custom_data~{chambered:1b}] run scoreboard players set @s djzc191.warn_cd 30
$execute if score @s djzc191.ch_ui matches 1 if items entity @s $(slot) *[minecraft:custom_data~{chambered:1b}] run title @s actionbar {"translate":"djzc191.hud.chambered","fallback":"已上膛","color":"green","bold":true}
scoreboard players set @s djzc191.q201_ins 0
scoreboard players set @s djzc191.ch_act 1
scoreboard players set @s djzc191.q201_bolt 1
scoreboard players set @s djzc191.hud_cd 55
$item modify entity @s $(slot) djzc191:q201_frame/bolt_01
