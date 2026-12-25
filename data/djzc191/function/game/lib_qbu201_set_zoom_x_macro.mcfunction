# 写入 QBU-201 智能加热瞄具变焦倍率 (8..16)
execute unless data storage djzc191:q201_zm_args {slot:"weapon.mainhand"} unless data storage djzc191:q201_zm_args {slot:"weapon.offhand"} run return 0
scoreboard players set #guard_num djzc191.tmp -1
execute store result score #guard_num djzc191.tmp run data get storage djzc191:q201_zm_args zm_val
execute unless score #guard_num djzc191.tmp matches 8..16 run return 0
$item modify entity @s $(slot) {function:"minecraft:set_custom_data",tag:"{zoom_x:$(zm_val)b}"}
$title @s actionbar ["",{"translate":"djzc191.hud.q201_zoom_prefix","fallback":"QBU-201智能加热瞄具变焦：","color":"gray"},{"text":"$(zm_val)×","color":"aqua","bold":true}]
