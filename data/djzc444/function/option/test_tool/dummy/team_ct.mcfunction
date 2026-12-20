# 将选中假人加入CT队伍并刷新配置对话框
execute unless entity @e[type=mannequin,tag=djzc.test_dummy_sel] run return 0
team join CT @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1]
function djzc444:option/test_tool/dummy/config_router