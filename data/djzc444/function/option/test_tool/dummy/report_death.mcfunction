# 宏：测试假人阵亡播报，动作栏显示致命一击实际掉血（剩余HP为0），再取玩家击杀记录队列队首按原版死亡消息tellraw全体玩家
$title @a[distance=..48] actionbar [{translate:"djzc.msg.test_dummy.prefix",fallback:"[假人%1$s号] ",color:"gold",with:["$(uid)"]},{translate:"djzc.msg.test_dummy.hit",fallback:"实际伤害-%1$s.%2$s",color:"red",bold:true,with:["$(di)","$(dd)"]},{translate:"djzc.msg.test_dummy.remain",fallback:"  ｜  剩余HP:%1$s.%2$s/%3$s",color:"gray",with:["$(hi)","$(hd)","$(hm)"]}]
# 击杀记录队列非空时取队首归因击杀者，击杀者不在线或队列为空时回退通用死亡消息
scoreboard players set #found djzc.test_dummy_calc 0
execute if data storage djzc:test_dummy_death queue[0] run function djzc444:option/test_tool/dummy/death_credit_load
$execute if score #found djzc.test_dummy_calc matches 0 run tellraw @a [{translate:"death.attack.generic",with:[{translate:"djzc.msg.test_dummy.death_name",fallback:"[假人%1$s号]",color:"gold",with:["$(uid)"]}]}]