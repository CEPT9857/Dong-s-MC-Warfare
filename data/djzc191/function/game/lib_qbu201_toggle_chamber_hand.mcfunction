# QBU-201 枪匠台膛内布尔开关（with storage djzc191:q201_hand）：已上膛则退膛，未上膛则上膛；点击即生效并立即刷新枪匠台
scoreboard players set @s djzc191.ch_ui 0
$execute if items entity @s $(slot) *[minecraft:custom_data~{chambered:1b}] run function djzc191:game/lib_qbu201_start_unchamber_hand with storage djzc191:q201_hand
$execute unless items entity @s $(slot) *[minecraft:custom_data~{chambered:1b}] run scoreboard players set @s djzc191.ch_ui 1
$execute unless items entity @s $(slot) *[minecraft:custom_data~{chambered:1b}] run function djzc191:game/lib_qbu201_start_chamber_hand with storage djzc191:q201_hand
execute unless score @s djzc191.q201_bolt matches 1 run scoreboard players set @s djzc191.ch_ui 0
