scoreboard players reset @s djzc.tp
scoreboard players reset @s djzc.option
#清空trigger防止BUG
#入口路由：非扩展模式或槽位为空/默认占位时走核心，否则交给Addon
execute unless score api djzc.option matches 1 run return run function djzc444:dialog/tp_system_core
execute unless data storage djzc:api tp_system_api run return run function djzc444:dialog/tp_system_core
execute if data storage djzc:api {tp_system_api:""} run return run function djzc444:dialog/tp_system_core
execute if data storage djzc:api {tp_system_api:"djzc999:api/noop"} run return run function djzc444:dialog/tp_system_core
function djzc999:api/tp_system with storage djzc:api