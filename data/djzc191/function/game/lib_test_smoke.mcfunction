# 游戏内一键冒烟测试 (/function djzc191:game/lib_test_smoke)
tellraw @s ["",{"text":"[191Sim Smoke Test] ","color":"gold","bold":true},{"translate":"djzc191.msg.smoke.start","fallback":"开始自检武器注册表、弹道遥测与GA 141-2010防弹系统...","color":"gray"}]
function djzc191:game/lib_weapon_registry
execute if data storage djzc191:reg wpn.qbz191 if data storage djzc191:reg wpn.qbu201 run tellraw @s {"translate":"djzc191.msg.smoke.registry","fallback":"  ✓ 武器注册表就绪：QBZ-191、QBU-201","color":"green"}
scoreboard players set @s djzc191.telemetry 1
tellraw @s {"translate":"djzc191.msg.smoke.telemetry","fallback":"  ✓ 已自动开启全武器外弹道遥测，支持5.8mm与12.7mm实时报数","color":"green"}
function djzc191:weapon/give
function djzc191:weapon/give_qbu201
function djzc191:weapon/give_ballistic_armor_special
tellraw @s {"translate":"djzc191.msg.smoke.give","fallback":"  ✓ 已发放QBZ-191 + QBU-201 + GA特殊级VII重型防弹全甲，可直接开火与打开改装台验收！","color":"aqua"}
