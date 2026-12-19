#Modified by CE_PT, 2026-12-19, ported from Polardivers-DLC (LGPL-2.1-or-later)
# 在玩家水平前方4格生成200HP无兵种测试假人
data modify storage djzc:test_dummy spawn_hp set value 200
data modify storage djzc:test_dummy spawn_type set value 0
function djzc444:option/test_tool/dummy/spawn_core