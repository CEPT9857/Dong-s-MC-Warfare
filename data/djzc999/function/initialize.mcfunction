scoreboard players set api djzc.option 1
#启用扩展模式

execute if score addon_init djzc.option matches 1 run return 0
#已初始化过则不再重复启用示例Addon或弹教程

function djzc999:enable
#仅首次启用扩展模式时开启示例Addon并写入分槽

scoreboard players set debug djzc.option 1
#顺手开debug，方便开发者看示例输出

scoreboard players set addon_init djzc.option 1
#标记示例addon已初始化

execute if entity @s[type=minecraft:player] run dialog show @s djzc999:api_tutorial
#弹出微型开发教程对话框