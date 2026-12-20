# 模式1：复制玩家位置、视角、姿态和皮肤档案，在原地生成假人
execute at @s run function djzc444:option/test_tool/dummy/summon_pair with storage djzc:test_dummy
data modify entity @e[type=mannequin,tag=djzc.test_dummy_new,limit=1] Rotation set from entity @s Rotation
data modify entity @e[type=mannequin,tag=djzc.test_dummy_new,limit=1] pose set value "standing"
execute if predicate djzc444:is_sneaking run data modify entity @e[type=mannequin,tag=djzc.test_dummy_new,limit=1] pose set value "crouching"
execute if predicate djzc444:is_fall_flying run data modify entity @e[type=mannequin,tag=djzc.test_dummy_new,limit=1] pose set value "fall_flying"
execute if score @s djzc.crawling matches 1 run data modify entity @e[type=mannequin,tag=djzc.test_dummy_new,limit=1] pose set value "fall_flying"
execute if data entity @s sleeping_pos run data modify entity @e[type=mannequin,tag=djzc.test_dummy_new,limit=1] sleeping_pos set from entity @s sleeping_pos
execute if data entity @s sleeping_pos run data modify entity @e[type=mannequin,tag=djzc.test_dummy_new,limit=1] pose set value "sleeping"
data modify entity @e[type=mannequin,tag=djzc.test_dummy_new,limit=1] profile set value {}
data modify entity @e[type=mannequin,tag=djzc.test_dummy_new,limit=1] profile.id set from entity @s UUID
function djzc444:option/test_tool/dummy/spawn_finish