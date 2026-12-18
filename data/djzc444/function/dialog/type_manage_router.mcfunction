scoreboard players reset @s djzc.option
#重置计分板，防止BUG

#非扩展模式：直接走固定核心
execute unless score api djzc.option matches 1 run return run function djzc444:dialog/type_manage_core

#扩展模式但API槽没填/为空/默认占位：回退核心，防止宏炸
execute unless data storage djzc:api type_manage_api run return run function djzc444:dialog/type_manage_core
execute if data storage djzc:api {type_manage_api:""} run return run function djzc444:dialog/type_manage_core
execute if data storage djzc:api {type_manage_api:"djzc999:api/noop"} run return run function djzc444:dialog/type_manage_core

#扩展模式：进入独立宏隔离层
function djzc999:api/type_manage with storage djzc:api