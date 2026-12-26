# 每 tick 推进标靶激活倒计时（对应1.21.11原版scheduleTick 8 tick），到期把标靶power清零
scoreboard players remove @e[type=minecraft:marker,tag=djzc191.target_active] djzc191.target_t 1
execute as @e[type=minecraft:marker,tag=djzc191.target_active,scores={djzc191.target_t=..0}] at @s if block ~ ~ ~ minecraft:target run setblock ~ ~ ~ minecraft:target[power=0]
kill @e[type=minecraft:marker,tag=djzc191.target_active,scores={djzc191.target_t=..0}]
