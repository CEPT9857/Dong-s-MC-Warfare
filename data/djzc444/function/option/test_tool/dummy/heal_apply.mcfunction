#Modified by CE_PT, 2026-12-19, ported from Polardivers-DLC (LGPL-2.1-or-later)
# 宏函数：回复满血、刷新头顶血量名并同步上次生命记录
$data modify entity @s Health set value $(hm).0f
$data modify entity @s CustomName set value {translate:"djzc.msg.test_dummy.name",fallback:"[假人%1$s号] %2$s.%3$s/%4$s",with:["$(uid)","$(hm)","0","$(hm)"],color:"yellow"}
scoreboard players operation @s djzc.test_dummy_prev = @s djzc.test_dummy_hp
scoreboard players operation @s djzc.test_dummy_prev *= #ten djzc.test_dummy_calc