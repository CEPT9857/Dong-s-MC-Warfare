#如果非DEBUG模式，则在自由传送区外，且非创造模式的玩家的操作会被跳过
execute if score debug djzc.option matches 0 as @s[predicate=!djzc444:height_under40,gamemode=!creative] run return fail

execute as @s at @s if score @s djzc.tp matches 1 run function djzc444:tp/tp_nearest_teammate
execute as @s at @s if score @s djzc.tp matches 2 run function djzc444:tp/tp_random_teammate

execute as @s at @s if score @s djzc.tp matches 3 run function djzc444:tp/tp_a with storage djzc:map tp_a

execute as @s at @s if score @s djzc.tp matches 4 run function djzc444:tp/tp_b with storage djzc:map tp_b

execute as @s at @s if score @s djzc.tp matches 5 run function djzc444:tp/tp_c with storage djzc:map tp_c
execute as @s at @s if score @s djzc.tp matches 6 run function djzc444:tp/tp_c1 with storage djzc:map tp_c1
execute as @s at @s if score @s djzc.tp matches 7 run function djzc444:tp/tp_c2 with storage djzc:map tp_c2
execute as @s at @s if score @s djzc.tp matches 8 run function djzc444:tp/tp_c3 with storage djzc:map tp_c3

execute as @s at @s if score @s djzc.tp matches 9 run function djzc444:tp/tp_d with storage djzc:map tp_d
execute as @s at @s if score @s djzc.tp matches 10 run function djzc444:tp/tp_d1 with storage djzc:map tp_d1
execute as @s at @s if score @s djzc.tp matches 11 run function djzc444:tp/tp_d2 with storage djzc:map tp_d2
execute as @s at @s if score @s djzc.tp matches 12 run function djzc444:tp/tp_d3 with storage djzc:map tp_d3

execute as @s at @s if score @s djzc.tp matches 13 run function djzc444:tp/tp_ct1 with storage djzc:map tp_ct1
execute as @s at @s if score @s djzc.tp matches 14 run function djzc444:tp/tp_ct2 with storage djzc:map tp_ct2

execute as @s at @s if score @s djzc.tp matches 15 run function djzc444:tp/tp_t1 with storage djzc:map tp_t1
execute as @s at @s if score @s djzc.tp matches 16 run function djzc444:tp/tp_t2 with storage djzc:map tp_t2

execute as @s at @s if score @s djzc.tp matches 17 run function djzc444:tp/tp_af1 with storage djzc:map tp_af1
execute as @s at @s if score @s djzc.tp matches 18 run function djzc444:tp/tp_af2 with storage djzc:map tp_af2
execute as @s at @s if score @s djzc.tp matches 19 run function djzc444:tp/tp_af3 with storage djzc:map tp_af3
execute as @s at @s if score @s djzc.tp matches 20 run function djzc444:tp/tp_af4 with storage djzc:map tp_af4