# QBU-201 默认镜内击发键：sprint (Ctrl)
scoreboard players set #kb_hit djzc191.tmp 0
execute if predicate djzc191:input/sprint_fire run scoreboard players set #kb_hit djzc191.tmp 1
execute if score #kb_hit djzc191.tmp matches 1 unless score @s djzc191.kb_e_ext matches 1 run scoreboard players set #act_ext djzc191.tmp 1
scoreboard players operation @s djzc191.kb_e_ext = #kb_hit djzc191.tmp
