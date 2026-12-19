# 测试假人：计分板与常量初始化
scoreboard objectives add djzc.test_dummy trigger {translate:"djzc.scoreboard.test_dummy",fallback:"测试假人配置"}
scoreboard objectives add djzc.test_dummy_hp dummy {translate:"djzc.scoreboard.test_dummy_hp",fallback:"假人生命上限"}
scoreboard objectives add djzc.test_dummy_prev dummy {translate:"djzc.scoreboard.test_dummy_prev",fallback:"假人上次生命"}
scoreboard objectives add djzc.test_dummy_uid dummy {translate:"djzc.scoreboard.test_dummy_uid",fallback:"假人编号"}
scoreboard objectives add djzc.test_dummy_calc dummy {translate:"djzc.scoreboard.test_dummy_calc",fallback:"假人伤害计算"}
scoreboard objectives add djzc.test_dummy_type dummy {translate:"djzc.scoreboard.test_dummy_type",fallback:"假人兵种"}
scoreboard objectives add djzc.test_dummy_mode dummy {translate:"djzc.scoreboard.test_dummy_mode",fallback:"假人召唤器模式"}
scoreboard players add #next djzc.test_dummy_uid 0
scoreboard players set #ten djzc.test_dummy_calc 10
scoreboard players set #forty djzc.test_dummy_calc 40