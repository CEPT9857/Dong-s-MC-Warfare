#头槽没有化学保护（空槽或换成了别的头盔）
#状态机还记着 1/2，说明这一 tick 面具刚离开头槽（被摘下/被换到物品栏）→ 立刻把头槽以外的面具重建回单独模型
#即使这里没触发（分数已清/附魔 tick 没跑），second.mcfunction 每秒还会兜底扫一次
execute if score @s djzc.cbrn_model matches 1..2 run function djzc444:game/lib_chemical_protection_mask_items
#让模型状态失效，否则下次同步会沿用旧值误判“没变化”而跳过重建
scoreboard players reset @s djzc.cbrn_model
#和原来的 return fail 等价：头槽没面具就不往下走
return fail