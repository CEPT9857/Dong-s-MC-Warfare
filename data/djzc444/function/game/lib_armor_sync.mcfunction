# 换队 / 发装备 / 切和谐模式时主动请求一次，second 每秒再兜一次底
# armor_team：1=CT，2=T，0/无分数=还没同步过
# 统一按 #djzc444:can_sync_armor 选择可同步护甲的实体（全部玩家与全部mannequin）
execute as @e[type=#djzc444:can_sync_armor,team=CT] unless score @s djzc444.armor_team matches 1 run function djzc444:game/lib_armor_sync/ct
execute as @e[type=#djzc444:can_sync_armor,team=T] unless score @s djzc444.armor_team matches 2 run function djzc444:game/lib_armor_sync/t

# 新发的白板（quartz）也要触发一次，队伍没变但材料还是白的
# 装备四个槽都看一眼，主动请求时当场换色，没请求时最多等一秒；背包槽只有玩家有，额外守卫玩家类型
execute as @e[type=#djzc444:can_sync_armor,team=CT] if items entity @s armor.* *[minecraft:trim={material:"minecraft:quartz",pattern:"minecraft:wild"}] run function djzc444:game/lib_armor_sync/ct
execute as @e[type=#djzc444:can_sync_armor,team=T] if items entity @s armor.* *[minecraft:trim={material:"minecraft:quartz",pattern:"minecraft:wild"}] run function djzc444:game/lib_armor_sync/t
execute as @e[type=#djzc444:can_sync_armor,team=CT] if entity @s[type=player] if items entity @s container.* *[minecraft:trim={material:"minecraft:quartz",pattern:"minecraft:wild"}] run function djzc444:game/lib_armor_sync/ct
execute as @e[type=#djzc444:can_sync_armor,team=T] if entity @s[type=player] if items entity @s container.* *[minecraft:trim={material:"minecraft:quartz",pattern:"minecraft:wild"}] run function djzc444:game/lib_armor_sync/t

# 盾牌：按和谐模式、队伍和 scj tag 换一次
execute as @e[type=#djzc444:can_sync_armor] run function djzc444:game/lib_armor_sync/shield_one