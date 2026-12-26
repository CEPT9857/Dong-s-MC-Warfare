scoreboard players reset @s djzc.option
#清空trigger防止BUG
execute as @s if entity @s[predicate=djzc444:height_under40] run function djzc444:dialog/tp_system_router
#如果在可配装区域，转发到传送(16)
execute as @s if entity @s[predicate=!djzc444:height_under40] run function djzc444:option/do_msg
#如果在非可配装区域，转发到步话机(12)