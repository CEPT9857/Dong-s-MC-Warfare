# QBU-201 单布尔状态切换（with storage djzc191:q201_ui toggle：slot/flag/modifier_on/modifier_off/sound_on/pitch_on/sound_off/pitch_off）
scoreboard players set #tog_cur djzc191.tmp 0
$execute if items entity @s $(slot) *[minecraft:custom_data~{$(flag):1b}] run scoreboard players set #tog_cur djzc191.tmp 1
$execute if score #tog_cur djzc191.tmp matches 0 run item modify entity @s $(slot) $(modifier_on)
$execute if score #tog_cur djzc191.tmp matches 1 run item modify entity @s $(slot) $(modifier_off)
function djzc191:game/lib_qbu201_sync_current_hand with storage djzc191:q201_hand
$execute if score #tog_cur djzc191.tmp matches 0 at @s run playsound djzc191:ui.gunsmith.$(sound_on) player @s ~ ~ ~ $(pitch_on)
$execute if score #tog_cur djzc191.tmp matches 1 at @s run playsound djzc191:ui.gunsmith.$(sound_off) player @s ~ ~ ~ $(pitch_off)
