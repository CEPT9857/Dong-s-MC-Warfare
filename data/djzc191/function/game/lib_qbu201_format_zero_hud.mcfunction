scoreboard players set #guard_num djzc191.tmp -1
execute store result score #guard_num djzc191.tmp run data get storage djzc191:hud q201_z_num
execute unless score #guard_num djzc191.tmp matches 100..1500 run return 0
$data modify storage djzc191:hud hud_zero set value {text:"$(q201_z_num)m",color:"gray"}
