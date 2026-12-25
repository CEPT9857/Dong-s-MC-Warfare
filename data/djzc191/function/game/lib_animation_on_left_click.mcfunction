# 左键动作路由（支持主手与副手 QBU-201、QBZ-191 刺刀、三种鼠标布局）
execute unless score @s djzc191.init matches 1 run function djzc191:player/init
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{djzc191_qbu201:1b}] run return run function djzc191:game/lib_qbu201_fire
execute if items entity @s weapon.offhand *[minecraft:custom_data~{djzc191_qbu201:1b}] run return run function djzc191:game/lib_qbu201_fire
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{bayonet:1b}] run return run function djzc191:game/lib_animation_start_stab
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{djzc191_gun:1b,ctrl_mode:0b}] run return run function djzc191:game/lib_animation_on_left_fire
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{djzc191_gun:1b,ctrl_mode:2b}] run return run function djzc191:game/lib_animation_on_left_fire
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{djzc191_gun:1b}] run return run function djzc191:game/lib_animation_toggle_aim
