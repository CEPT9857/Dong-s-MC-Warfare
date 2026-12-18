scoreboard players reset @s djzc.option
#清空trigger防止BUG
#入口路由：非扩展模式或槽位为空/默认占位时走核心，否则交给Addon
execute unless score api djzc.option matches 1 run return run function djzc444:dialog/userbook_core
execute unless data storage djzc:api userbook_api run return run function djzc444:dialog/userbook_core
execute if data storage djzc:api {userbook_api:""} run return run function djzc444:dialog/userbook_core
execute if data storage djzc:api {userbook_api:"djzc999:api/noop"} run return run function djzc444:dialog/userbook_core
function djzc999:api/userbook with storage djzc:api