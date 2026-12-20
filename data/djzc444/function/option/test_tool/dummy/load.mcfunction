# 测试假人：计分板与常量初始化
scoreboard objectives add djzc.test_dummy trigger {translate:"djzc.scoreboard.test_dummy",fallback:"测试假人配置"}
scoreboard objectives add djzc.test_dummy_hp dummy {translate:"djzc.scoreboard.test_dummy_hp",fallback:"假人生命上限"}
scoreboard objectives add djzc.test_dummy_def_hp dummy {translate:"djzc.scoreboard.test_dummy_def_hp",fallback:"默认假人生命上限"}
scoreboard objectives add djzc.test_dummy_def_type dummy {translate:"djzc.scoreboard.test_dummy_def_type",fallback:"默认假人兵种"}
scoreboard objectives add djzc.test_dummy_prev dummy {translate:"djzc.scoreboard.test_dummy_prev",fallback:"假人上次生命"}
scoreboard objectives add djzc.test_dummy_last dummy {translate:"djzc.scoreboard.test_dummy_last",fallback:"假人镜像生命"}
scoreboard objectives add djzc.test_dummy_max dummy {translate:"djzc.scoreboard.test_dummy_max",fallback:"假人镜像生命上限"}
scoreboard objectives add djzc.test_dummy_uid dummy {translate:"djzc.scoreboard.test_dummy_uid",fallback:"假人编号"}
scoreboard objectives add djzc.test_dummy_calc dummy {translate:"djzc.scoreboard.test_dummy_calc",fallback:"假人伤害计算"}
scoreboard objectives add djzc.test_dummy_type dummy {translate:"djzc.scoreboard.test_dummy_type",fallback:"假人兵种"}
scoreboard objectives add djzc.test_dummy_mode dummy {translate:"djzc.scoreboard.test_dummy_mode",fallback:"假人召唤器模式"}
scoreboard objectives add djzc.crawling dummy
# 是的，我们故意没有设计自动刷新编号的功能，终有一天，玩家们会发现，假人编号已经从1开始，数到9999、99999、999999……甚至更大，仿佛在诉说着一个时代的终结。
scoreboard players add #next djzc.test_dummy_uid 0

scoreboard players set #ten djzc.test_dummy_calc 10
scoreboard players set #forty djzc.test_dummy_calc 40
# 清空玩家击杀记录队列，避免重载后残留旧击杀者
data modify storage djzc:test_dummy_death queue set value []