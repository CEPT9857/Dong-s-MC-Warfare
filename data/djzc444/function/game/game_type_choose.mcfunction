#如果非DEBUG模式，则在选择装备区外，且非创造模式的玩家的操作会被跳过
execute if score debug djzc.option matches 0 as @a[predicate=!djzc444:height_under40,gamemode=!creative] run return fail
#分配兵种
execute as @s at @s if score @s djzc.type_choose matches 1 run function djzc444:type/choose/choose_jzb
execute as @s at @s if score @s djzc.type_choose matches 2 run function djzc444:type/choose/choose_jjs
execute as @s at @s if score @s djzc.type_choose matches 3 run function djzc444:type/choose/choose_fkb
execute as @s at @s if score @s djzc.type_choose matches 4 run function djzc444:type/choose/choose_ltjd
execute as @s at @s if score @s djzc.type_choose matches 5 run function djzc444:type/choose/choose_scj
execute as @s at @s if score @s djzc.type_choose matches 6 run function djzc444:type/choose/choose_yqb
execute as @s at @s if score @s djzc.type_choose matches 7 run function djzc444:type/choose/choose_ggne
execute as @s[team=CT] at @s if score @s djzc.type_choose matches 8 run function djzc444:type/choose/choose_bzb with storage djzc:map tp_ct_bzb
execute as @s[team=T] at @s if score @s djzc.type_choose matches 8 run function djzc444:type/choose/choose_bzb with storage djzc:map tp_t_bzb