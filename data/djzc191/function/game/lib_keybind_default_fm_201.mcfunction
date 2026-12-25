# QBU-201 默认快慢机（保险）键：与 QBZ-191 快慢机一致的 Shift+S+A+D
scoreboard players set #kb_hit djzc191.tmp 0
execute if predicate djzc191:input/asd_firemode unless score @s djzc191.ad_held matches 1 run scoreboard players set #kb_hit djzc191.tmp 1
execute if score #kb_hit djzc191.tmp matches 1 unless score @s djzc191.kb_e_fm matches 1 run scoreboard players set #act_fm djzc191.tmp 1
scoreboard players operation @s djzc191.kb_e_fm = #kb_hit djzc191.tmp
