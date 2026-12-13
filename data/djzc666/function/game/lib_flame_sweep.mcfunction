# 笔直火柱 · 段调度（0.5 格步进，1..40）
# 每段 d = seg × 0.5 格，从 0.5 到 20 格
# 本函数不直接用 $(d) 宏：宏由 step 通过 with storage 读取（sweep 自身没有宏上下文）
scoreboard players operation #d djzc666.flame_calc = #seg djzc666.flame_calc
execute store result storage djzc666:flame d double 0.5 run scoreboard players get #d djzc666.flame_calc

# 单段交给 step（带宏调用），用返回值决定是否继续：
#   1 = 正常推进；0 = 被实心方块挡住，立即停止
execute store result score #go djzc666.flame_calc run function djzc666:game/lib_flame_step with storage djzc666:flame

# 推进
scoreboard players add #seg djzc666.flame_calc 1
execute if score #seg djzc666.flame_calc <= #forty djzc666.flame_calc if score #go djzc666.flame_calc matches 1 run function djzc666:game/lib_flame_sweep
