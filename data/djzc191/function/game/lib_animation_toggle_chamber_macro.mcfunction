# QBZ-191 枪匠台膛内布尔开关（with storage djzc191:hand）：已上膛则退膛，未上膛则上膛
scoreboard players set @s djzc191.ch_auto 0
$execute if items entity @s $(slot) *[minecraft:custom_data~{chambered:1b}] run function djzc191:game/lib_animation_start_unchamber with storage djzc191:hand
$execute unless items entity @s $(slot) *[minecraft:custom_data~{chambered:1b}] run function djzc191:game/lib_animation_start_chamber with storage djzc191:hand
