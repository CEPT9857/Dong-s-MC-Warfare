# 统一持枪每 tick 调度：主手优先选出主控武器（storage djzc191:cur），按 id 分派到 weapons/<id>/tick；双持时副手武器并行推进动画
function djzc191:game/lib_weapon_resolve_hand

# 选出主控武器：主手优先、副手兜底（各枪解析上下文整体拷入 cur）
data remove storage djzc191:cur id
execute if data storage djzc191:q201_hand {slot:"weapon.mainhand"} run data modify storage djzc191:cur slot set from storage djzc191:q201_hand slot
execute if data storage djzc191:q201_hand {slot:"weapon.mainhand"} run data modify storage djzc191:cur nbt_path set from storage djzc191:q201_hand nbt_path
execute if data storage djzc191:q201_hand {slot:"weapon.mainhand"} run data modify storage djzc191:cur id set value "qbu201"
execute unless data storage djzc191:cur id if data storage djzc191:hand {slot:"weapon.mainhand"} run data modify storage djzc191:cur slot set from storage djzc191:hand slot
execute unless data storage djzc191:cur id if data storage djzc191:hand {slot:"weapon.mainhand"} run data modify storage djzc191:cur nbt_path set from storage djzc191:hand nbt_path
execute unless data storage djzc191:cur id if data storage djzc191:hand {slot:"weapon.mainhand"} run data modify storage djzc191:cur id set value "qbz191"
execute unless data storage djzc191:cur id if data storage djzc191:q201_hand {slot:"weapon.offhand"} run data modify storage djzc191:cur slot set from storage djzc191:q201_hand slot
execute unless data storage djzc191:cur id if data storage djzc191:q201_hand {slot:"weapon.offhand"} run data modify storage djzc191:cur nbt_path set from storage djzc191:q201_hand nbt_path
execute unless data storage djzc191:cur id if data storage djzc191:q201_hand {slot:"weapon.offhand"} run data modify storage djzc191:cur id set value "qbu201"
execute unless data storage djzc191:cur id if data storage djzc191:hand {slot:"weapon.offhand"} run data modify storage djzc191:cur slot set from storage djzc191:hand slot
execute unless data storage djzc191:cur id if data storage djzc191:hand {slot:"weapon.offhand"} run data modify storage djzc191:cur nbt_path set from storage djzc191:hand nbt_path
execute unless data storage djzc191:cur id if data storage djzc191:hand {slot:"weapon.offhand"} run data modify storage djzc191:cur id set value "qbz191"
# 主控 201 时由 QBU-201 接管主调度；双持且副手 191 在开火帧时仍平滑推进 191 帧
execute if data storage djzc191:cur {id:"qbu201"} run function djzc191:game/lib_weapon_dispatch with storage djzc191:cur
execute if data storage djzc191:cur {id:"qbu201"} if data storage djzc191:hand {slot:"weapon.offhand"} if score @s djzc191.state matches 1 run function djzc191:game/lib_animation_tick_fire with storage djzc191:hand
execute unless data storage djzc191:cur {id:"qbu201"} if score @s djzc191.prev_q201 matches 1 run attribute @s minecraft:movement_speed modifier remove djzc191:ads_q201_2x
execute unless data storage djzc191:cur {id:"qbu201"} if score @s djzc191.prev_q201 matches 1 run attribute @s minecraft:movement_speed modifier remove djzc191:ads_q201_3x
execute unless data storage djzc191:cur {id:"qbu201"} if score @s djzc191.prev_q201 matches 1 run attribute @s minecraft:movement_speed modifier remove djzc191:ads_q201_rail
execute unless data storage djzc191:cur {id:"qbu201"} run scoreboard players set @s djzc191.q201_scoping 0
execute unless data storage djzc191:cur {id:"qbu201"} run scoreboard players set @s djzc191.q201_rail_ads 0
execute unless data storage djzc191:cur {id:"qbu201"} run scoreboard players set @s djzc191.prev_q201 0
# 主手 191 + 副手 201 双持时，推进副手 201 的拉栓/换弹动画但不抢占改枪台与 HUD
execute unless data storage djzc191:cur {id:"qbu201"} if data storage djzc191:q201_hand {slot:"weapon.offhand"} if score @s djzc191.q201_bolt matches 1.. run function djzc191:game/lib_qbu201_tick_bolt with storage djzc191:q201_hand
execute unless data storage djzc191:cur {id:"qbu201"} if data storage djzc191:q201_hand {slot:"weapon.offhand"} if score @s djzc191.q201_rel matches 1.. run function djzc191:game/lib_qbu201_tick_reload with storage djzc191:q201_hand
execute if data storage djzc191:cur {id:"qbu201"} run return 0

# 4. 未持枪时立即清理开镜移速修饰符并复位开镜状态
execute unless data storage djzc191:hand slot if score @s djzc191.zoom_mode matches 1.. run function djzc191:game/lib_animation_clear_ads_zoom
execute unless data storage djzc191:hand slot if score @s djzc191.state matches 4..7 run scoreboard players set @s djzc191.frame 0
execute unless data storage djzc191:hand slot if score @s djzc191.state matches 4..7 run scoreboard players set @s djzc191.state 0
execute unless data storage djzc191:hand slot run scoreboard players set @s djzc191.aim_lock 0
execute unless data storage djzc191:hand slot run scoreboard players set @s djzc191.burst_rem 0

# 5. 未持枪但手持独立 QKC-191 刺刀：支持自定义键位快速上刺刀，HUD 仅在非提示冷却期间显示
execute unless data storage djzc191:hand slot if items entity @s weapon.* *[minecraft:custom_data~{djzc191_bayonet:1b}] if predicate djzc191:input/ad_gunsmith unless score @s djzc191.ad_held matches 1 run function djzc191:game/lib_attachment_quick_mount_bayonet
execute unless data storage djzc191:hand slot run scoreboard players set @s djzc191.prev_hold 0
execute unless data storage djzc191:hand slot unless items entity @s weapon.* *[minecraft:custom_data~{djzc191_bayonet:1b}] run scoreboard players set @s djzc191.prev_bayo_hold 0
execute unless data storage djzc191:hand slot if items entity @s weapon.* *[minecraft:custom_data~{djzc191_bayonet:1b}] unless score @s djzc191.prev_bayo_hold matches 1 run scoreboard players set @s djzc191.hud_cd 45
execute unless data storage djzc191:hand slot if items entity @s weapon.* *[minecraft:custom_data~{djzc191_bayonet:1b}] run scoreboard players set @s djzc191.prev_bayo_hold 1
execute unless data storage djzc191:hand slot if score @s djzc191.hud_cd matches 1.. if score @s djzc191.warn_cd matches ..0 if items entity @s weapon.* *[minecraft:custom_data~{djzc191_bayonet:1b}] run title @s actionbar ["",{"translate":"item.djzc191.qkc191","fallback":"QKC-191","color":"gold","bold":true},{"text":"   ","color":"dark_gray"},{"translate":"djzc191.hud.bayonet_mount_hint","fallback":"[%1$s+%2$s+%3$s] 上刺刀","color":"gray","with":[{"keybind":"key.sneak","color":"aqua"},{"keybind":"key.left","color":"aqua"},{"keybind":"key.right","color":"aqua"}]}]
execute unless data storage djzc191:hand slot run scoreboard players set @s djzc191.ad_held 0
execute unless data storage djzc191:hand slot if predicate djzc191:input/ad_any run scoreboard players set @s djzc191.ad_held 1
execute unless data storage djzc191:hand slot unless data storage djzc191:cur id run return 0
# 191 主控每 tick 调度（其他已注册武器同样由 weapons/<id>/tick 承接）
execute if data storage djzc191:cur id run function djzc191:game/lib_weapon_dispatch with storage djzc191:cur
