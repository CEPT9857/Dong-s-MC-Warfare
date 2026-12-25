# 原子提交快速上刺刀（双重校验 + 40tick提示保护）
$execute unless items entity @s $(bayo_slot) *[minecraft:custom_data~{djzc191_bayonet:1b}] run return 0
$execute unless items entity @s $(gun_slot) *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run return 0
$item replace entity @s $(bayo_slot) with minecraft:air
$item modify entity @s $(gun_slot) djzc191:attach/bayonet_on
execute at @s run playsound djzc191:ui.gunsmith.bayonet_attach player @s ~ ~ ~ 0.9 1.0
scoreboard players set @s djzc191.warn_cd 40
title @s actionbar {"translate":"djzc191.hud.bayonet_mounted","fallback":"QKC-191已装配至枪口","color":"green","bold":true}
tellraw @s ["",{"text":"[QKC-191] ","color":"gold","bold":true},{"translate":"djzc191.msg.bayonet.quick_ok","fallback":"已将QKC-191装配至QBZ-191枪口。","color":"green"}]
advancement grant @s only djzc191:bayonet_charge
