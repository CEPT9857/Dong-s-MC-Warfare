# 以玩家UUID[0..3]与#a0..#a3逐一比对，全部相同说明是该玩家左键了交互实体，提示按右键打开配置界面
execute store result score #p0 djzc.test_dummy_calc run data get entity @s UUID[0]
execute unless score #p0 djzc.test_dummy_calc = #a0 djzc.test_dummy_calc run return 0
execute store result score #p1 djzc.test_dummy_calc run data get entity @s UUID[1]
execute unless score #p1 djzc.test_dummy_calc = #a1 djzc.test_dummy_calc run return 0
execute store result score #p2 djzc.test_dummy_calc run data get entity @s UUID[2]
execute unless score #p2 djzc.test_dummy_calc = #a2 djzc.test_dummy_calc run return 0
execute store result score #p3 djzc.test_dummy_calc run data get entity @s UUID[3]
execute unless score #p3 djzc.test_dummy_calc = #a3 djzc.test_dummy_calc run return 0
$title @s actionbar [{translate:"djzc.msg.test_dummy.prefix",fallback:"[假人%1$s号] ",color:"gold",with:["$(uid)"]},{translate:"djzc.msg.test_dummy.left_click_hint",fallback:"检测到附近有空手玩家，如有需要，请按%1$s打开假人配置界面",color:"yellow",with:[{keybind:"key.use",color:"gold"}]}]