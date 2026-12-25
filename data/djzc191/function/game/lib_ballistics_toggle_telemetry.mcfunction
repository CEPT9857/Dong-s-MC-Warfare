# 切换外弹道遥测输出
scoreboard players set #tel_next djzc191.tmp 1
execute if score @s djzc191.telemetry matches 1 run scoreboard players set #tel_next djzc191.tmp 0
scoreboard players operation @s djzc191.telemetry = #tel_next djzc191.tmp
execute if score @s djzc191.telemetry matches 1 run tellraw @s {"translate":"djzc191.msg.telemetry.on","fallback":"外弹道遥测已开启。","color":"green"}
execute if score @s djzc191.telemetry matches 0 run tellraw @s {"translate":"djzc191.msg.telemetry.off","fallback":"外弹道遥测已关闭。","color":"gray"}
