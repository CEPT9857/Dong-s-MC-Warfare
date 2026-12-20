# 交互实体被左键后读取attack记录里的攻击者UUID（4个int）存入临时假名分数，清掉attack记录避免每tick重复提示，再遍历在线玩家比对
execute store result score #a0 djzc.test_dummy_calc run data get entity @s attack.player[0]
execute store result score #a1 djzc.test_dummy_calc run data get entity @s attack.player[1]
execute store result score #a2 djzc.test_dummy_calc run data get entity @s attack.player[2]
execute store result score #a3 djzc.test_dummy_calc run data get entity @s attack.player[3]
data remove entity @s attack
execute store result storage djzc:test_dummy_hit uid int 1 run scoreboard players get @s djzc.test_dummy_uid
execute as @a run function djzc444:option/test_tool/dummy/attack_notify with storage djzc:test_dummy_hit