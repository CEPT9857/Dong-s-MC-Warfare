scoreboard players set @s djzc191.hud_cd 45
# 解析6位火控与射表配置 1 A F ZZZ (gas / firemode / zero_m)
scoreboard players remove @s djzc191.tmp 100000

# 1. 导气调节器三档 (万位: 0常规 / 1闭气 / 2高流)
scoreboard players set #want_gas djzc191.tmp 0
execute if score @s djzc191.tmp matches 20000.. run scoreboard players set #want_gas djzc191.tmp 2
execute if score @s djzc191.tmp matches 20000.. run scoreboard players remove @s djzc191.tmp 20000
execute if score @s djzc191.tmp matches 10000..19999 run scoreboard players set #want_gas djzc191.tmp 1
execute if score @s djzc191.tmp matches 10000..19999 run scoreboard players remove @s djzc191.tmp 10000
$execute if score #want_gas djzc191.tmp matches 0 run item modify entity @s $(slot) djzc191:gas/normal
$execute if score #want_gas djzc191.tmp matches 1 run item modify entity @s $(slot) djzc191:gas/closed
$execute if score #want_gas djzc191.tmp matches 2 run item modify entity @s $(slot) djzc191:gas/high
scoreboard players operation @s djzc191.gas = #want_gas djzc191.tmp

# 2. 快慢机三档 (千位: 0保险 / 2连发 / 1单发)
scoreboard players set #want_fm djzc191.tmp 0
execute if score @s djzc191.tmp matches 2000.. run scoreboard players set #want_fm djzc191.tmp 2
execute if score @s djzc191.tmp matches 2000.. run scoreboard players remove @s djzc191.tmp 2000
execute if score @s djzc191.tmp matches 1000..1999 run scoreboard players set #want_fm djzc191.tmp 1
execute if score @s djzc191.tmp matches 1000..1999 run scoreboard players remove @s djzc191.tmp 1000
$execute if score #want_fm djzc191.tmp matches 0 run item modify entity @s $(slot) djzc191:firemode/safe
$execute if score #want_fm djzc191.tmp matches 1 run item modify entity @s $(slot) djzc191:firemode/semi
$execute if score #want_fm djzc191.tmp matches 2 run item modify entity @s $(slot) djzc191:firemode/auto
scoreboard players operation @s djzc191.firemode = #want_fm djzc191.tmp

# 3. 表尺归零距离 (后三位 100/200/300/400)
$execute if score @s djzc191.tmp matches ..150 run item modify entity @s $(slot) djzc191:zero/z100
$execute if score @s djzc191.tmp matches 151..250 run item modify entity @s $(slot) djzc191:zero/z200
$execute if score @s djzc191.tmp matches 251..350 run item modify entity @s $(slot) djzc191:zero/z300
$execute if score @s djzc191.tmp matches 351.. run item modify entity @s $(slot) djzc191:zero/z400

execute at @s run playsound djzc191:ui.gunsmith.attach player @s ~ ~ ~ 0.75 1.0
data modify storage djzc191:ui keep_feedback set value 1b
function djzc191:game/lib_gunsmith_open
