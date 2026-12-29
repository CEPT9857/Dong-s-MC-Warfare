# 实验性交互实体左键全自动（ctrl_mode:2b）：全自动档点击启停真连续扫射，再点左键/右键/换弹/切枪立即停火
scoreboard players operation #ie_uid djzc191.tmp = @s djzc191.p_uid
scoreboard players set #ie_exists djzc191.tmp 0
execute as @e[type=minecraft:interaction,tag=djzc191.ie_lc] if score @s djzc191.b_owner = #ie_uid djzc191.tmp run scoreboard players set #ie_exists djzc191.tmp 1
execute if score #ie_exists djzc191.tmp matches 0 at @s anchored eyes positioned ^0 ^-0.75 ^1.5 run summon minecraft:interaction ~ ~ ~ {width:1.6f,height:1.6f,response:0b,Tags:["djzc191.ie_lc","djzc191.ie_new"]}
execute if score #ie_exists djzc191.tmp matches 0 as @e[type=minecraft:interaction,tag=djzc191.ie_new] run scoreboard players operation @s djzc191.b_owner = #ie_uid djzc191.tmp
tag @e[type=minecraft:interaction,tag=djzc191.ie_new] remove djzc191.ie_new

# 跟随玩家视线前方并检测左键攻击事件
scoreboard players set #ie_fired djzc191.tmp 0
execute at @s anchored eyes positioned ^0 ^-0.75 ^1.5 as @e[type=minecraft:interaction,tag=djzc191.ie_lc] if score @s djzc191.b_owner = #ie_uid djzc191.tmp run tp @s ~ ~ ~
execute as @e[type=minecraft:interaction,tag=djzc191.ie_lc] if score @s djzc191.b_owner = #ie_uid djzc191.tmp if data entity @s attack run scoreboard players set #ie_fired djzc191.tmp 1
execute as @e[type=minecraft:interaction,tag=djzc191.ie_lc] if score @s djzc191.b_owner = #ie_uid djzc191.tmp if data entity @s attack run data remove entity @s attack

# 全自动档（firemode=2 且非闭气）：左键点击启停连续全自动（无发数上限）
scoreboard players set #ie_is_auto djzc191.tmp 0
execute if score @s djzc191.firemode matches 2 unless score @s djzc191.gas matches 1 run scoreboard players set #ie_is_auto djzc191.tmp 1
execute if score #ie_fired djzc191.tmp matches 1 if score #ie_is_auto djzc191.tmp matches 1 if score @s djzc191.ie_auto matches 1 run scoreboard players set @s djzc191.ie_auto 2
execute if score #ie_fired djzc191.tmp matches 1 if score #ie_is_auto djzc191.tmp matches 1 if score @s djzc191.ie_auto matches 0 run scoreboard players set @s djzc191.ie_auto 1
execute if score @s djzc191.ie_auto matches 2 run scoreboard players set @s djzc191.ie_auto 0
execute if score @s djzc191.ie_auto matches 2 run scoreboard players set @s djzc191.burst_rem 0
execute if score #ie_is_auto djzc191.tmp matches 0 run scoreboard players set @s djzc191.ie_auto 0

# 非全自动档位直接单发响应
execute if score #ie_fired djzc191.tmp matches 1 if score #ie_is_auto djzc191.tmp matches 0 run function djzc191:game/lib_animation_on_left_fire

# 持续全自动扫射驱动（按 750/800 RPM 连续击发，状态栏明确提示停火方式）
execute if score @s djzc191.ie_auto matches 1 if score @s djzc191.rpm_cd matches ..0 unless score @s djzc191.state matches 2 unless score @s djzc191.state matches 8 unless score @s djzc191.state matches 9 unless score @s djzc191.state matches 10 run function djzc191:game/lib_animation_fire_single_round with storage djzc191:hand
execute if score @s djzc191.ie_auto matches 1 run title @s actionbar ["",{"translate":"djzc191.hud.ie_auto_scan","fallback":"● 全自动扫射中 ","color":"red","bold":true},{"translate":"djzc191.hud.ie_auto_stop","fallback":"[再次左键 / 右键 停火]","color":"yellow"}]
