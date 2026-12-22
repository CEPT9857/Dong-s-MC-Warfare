#单次轰炸操作（由 lib_boom_marker 调用）
#@s = 执行点击的玩家
#处理：射线检测 → 物品耐久 → 分数重置 → 生成轰炸标记

#执行基于djzc555的即时射线检测（替代原 mark1→mark2 逐tick飞行）
function djzc555:raycast/ground

#重置右键分数
scoreboard players reset @s djzc.r_click5
#然后发个进度冷静一下
advancement grant @s only djzc444:fight/wea_boom_marker

#在射线检测命中/终点位置生成轰炸标记实体（mark3 = 1秒后爆炸）
execute if data storage djzc555:raycast result.x run function djzc555:raycast/spawn_at_result with storage djzc555:raycast result

#扣掉轰炸指示器的耐久（debug模式不扣）
execute unless score debug djzc.option matches 1 if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{tags:["djzc444.boom_marker"]}] run item modify entity @s weapon.mainhand djzc444:damage_half
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{tags:["djzc444.boom_marker"]}] run return fail
execute unless score debug djzc.option matches 1 if items entity @s weapon.offhand minecraft:carrot_on_a_stick[minecraft:custom_data~{tags:["djzc444.boom_marker"]}] run item modify entity @s weapon.offhand djzc444:damage_half