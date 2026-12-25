# 清理世界中全部在飞的191模拟器弹头
execute store result score #clr_cnt djzc191.tmp run kill @e[type=minecraft:marker,tag=djzc191.bullet]
tellraw @s ["",{"translate":"djzc191.msg.clear_bullets","fallback":"已清理在飞弹头：","color":"aqua"},{"score":{"name":"#clr_cnt","objective":"djzc191.tmp"},"color":"white","bold":true}]
