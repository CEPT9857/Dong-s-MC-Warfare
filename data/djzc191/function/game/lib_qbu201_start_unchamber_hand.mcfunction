# QBU-201 手动退膛（with storage djzc191:q201_hand）：须解除保险、枪托展开且已上膛，复用 44 帧换弹动画（拔弹匣→回填→插回弹匣）并于结束时退膛上保险
execute if score @s djzc191.q201_rel matches 1.. run return 0
execute if score @s djzc191.q201_bolt matches 1.. run return 0
execute if score @s djzc191.q201_ins matches 1.. run return 0
$execute if items entity @s $(slot) *[minecraft:custom_data~{safety:1b}] at @s run playsound djzc191:weapon.qbu201.dry_fire player @s ~ ~ ~ 0.75 1.15
$execute if items entity @s $(slot) *[minecraft:custom_data~{safety:1b}] run scoreboard players set @s djzc191.warn_cd 35
$execute if items entity @s $(slot) *[minecraft:custom_data~{safety:1b}] run title @s actionbar {"translate":"djzc191.hud.safety_locked","fallback":"保险已锁，请先解除保险","color":"gray","bold":true}
$execute if items entity @s $(slot) *[minecraft:custom_data~{safety:1b}] run return 0
$execute unless items entity @s $(slot) *[minecraft:custom_data~{chambered:1b}] run return 0
$execute if items entity @s $(slot) *[minecraft:custom_data~{stock_fold:1b}] at @s run playsound djzc191:weapon.qbu201.dry_fire player @s ~ ~ ~ 0.65 1.15
$execute if items entity @s $(slot) *[minecraft:custom_data~{stock_fold:1b}] run scoreboard players set @s djzc191.warn_cd 35
$execute if items entity @s $(slot) *[minecraft:custom_data~{stock_fold:1b}] run title @s actionbar {"translate":"djzc191.hud.bolt_stock_blocked","fallback":"枪栓被折叠的枪托挡住了","color":"red","bold":true}
$execute if items entity @s $(slot) *[minecraft:custom_data~{stock_fold:1b}] run return 0
# 枪匠台开关：点击即写未上膛，换弹式退膛动画结束只收尾
function djzc191:game/lib_qbu201_set_chambered_off with storage djzc191:q201_hand
scoreboard players set @s djzc191.q201_ins 0
scoreboard players set @s djzc191.ch_act 2
scoreboard players set @s djzc191.q201_rel 1
scoreboard players set @s djzc191.hud_cd 55
$item modify entity @s $(slot) djzc191:q201_frame/rel_01
