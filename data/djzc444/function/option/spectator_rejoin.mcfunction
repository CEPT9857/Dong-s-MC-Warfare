#旁观者一键重进：清 trigger、切冒险模式、按队伍回到配装处并弹出选阵营对话框
scoreboard players reset @s djzc.option
gamemode adventure @s
execute if entity @s[team=CT] run tp @s -405 30 -809
execute if entity @s[team=T] run tp @s -397 30 -809
execute unless entity @s[team=CT] unless entity @s[team=T] run tp @s -434 41 -709 -505 0
dialog show @s djzc444:team_selection