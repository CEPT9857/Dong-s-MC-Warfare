# 回满选中假人的血量并刷新配置对话框
execute unless entity @e[type=mannequin,tag=djzc.test_dummy_sel] run return 0
execute as @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] run function djzc444:option/test_tool/dummy/heal_self
function djzc444:option/test_tool/dummy/config_router