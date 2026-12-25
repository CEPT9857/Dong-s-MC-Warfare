# 每 tick 调度 5.8mm / 12.7mm 弹匣压弹 (ml_mode=1) 与空手退弹 (ml_mode=2)，6 帧循环 = 0.30s/发
# 未按住右键：立即复位并解锁 ml_mode
execute unless score @s djzc191.ml_hold matches 1.. run function djzc191:game/lib_magazine_reset_hand_load
execute unless score @s djzc191.ml_hold matches 1.. run return 0

# 识别弹匣口径与位置：#ml_cal (1=5.8mm, 2=12.7mm), #ml_mhand (1=mainhand, 2=offhand)
scoreboard players set #ml_cal djzc191.tmp 0
scoreboard players set #ml_mhand djzc191.tmp 0
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{djzc191_mag:1b}] run scoreboard players set #ml_cal djzc191.tmp 1
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{djzc191_mag:1b}] run scoreboard players set #ml_mhand djzc191.tmp 1
execute if score #ml_cal djzc191.tmp matches 0 if items entity @s weapon.offhand *[minecraft:custom_data~{djzc191_mag:1b}] run scoreboard players set #ml_cal djzc191.tmp 1
execute if score #ml_cal djzc191.tmp matches 1 if score #ml_mhand djzc191.tmp matches 0 run scoreboard players set #ml_mhand djzc191.tmp 2
execute if score #ml_cal djzc191.tmp matches 0 if items entity @s weapon.mainhand *[minecraft:custom_data~{djzc191_qbu201_mag:1b}] run scoreboard players set #ml_cal djzc191.tmp 2
execute if score #ml_cal djzc191.tmp matches 2 run scoreboard players set #ml_mhand djzc191.tmp 1
execute if score #ml_cal djzc191.tmp matches 0 if items entity @s weapon.offhand *[minecraft:custom_data~{djzc191_qbu201_mag:1b}] run scoreboard players set #ml_cal djzc191.tmp 2
execute if score #ml_cal djzc191.tmp matches 2 if score #ml_mhand djzc191.tmp matches 0 run scoreboard players set #ml_mhand djzc191.tmp 2

execute if score #ml_cal djzc191.tmp matches 0 run function djzc191:game/lib_magazine_reset_hand_load
execute if score #ml_cal djzc191.tmp matches 0 run return 0

# 识别另一只手状态：#ml_other (0=不匹配物品, 1=匹配弹药, 2=空手)
scoreboard players set #ml_other djzc191.tmp 0
execute if score #ml_mhand djzc191.tmp matches 1 unless items entity @s weapon.offhand * run scoreboard players set #ml_other djzc191.tmp 2
execute if score #ml_mhand djzc191.tmp matches 2 unless items entity @s weapon.mainhand * run scoreboard players set #ml_other djzc191.tmp 2
execute if score #ml_cal djzc191.tmp matches 1 if score #ml_mhand djzc191.tmp matches 1 if items entity @s weapon.offhand *[minecraft:custom_data~{djzc191_ammo58:1b}] run scoreboard players set #ml_other djzc191.tmp 1
execute if score #ml_cal djzc191.tmp matches 1 if score #ml_mhand djzc191.tmp matches 2 if items entity @s weapon.mainhand *[minecraft:custom_data~{djzc191_ammo58:1b}] run scoreboard players set #ml_other djzc191.tmp 1
execute if score #ml_cal djzc191.tmp matches 2 if score #ml_mhand djzc191.tmp matches 1 if items entity @s weapon.offhand *[minecraft:custom_data~{djzc191_ammo127:1b}] run scoreboard players set #ml_other djzc191.tmp 1
execute if score #ml_cal djzc191.tmp matches 2 if score #ml_mhand djzc191.tmp matches 2 if items entity @s weapon.mainhand *[minecraft:custom_data~{djzc191_ammo127:1b}] run scoreboard players set #ml_other djzc191.tmp 1

# 首次按下右键时锁定模式：1=压弹 (手拿匹配弹药), 2=退弹 (另一手空手)
# 锁定后即使退出的子弹落入原本空着的主手，也不会中途反转成压弹！
execute unless score @s djzc191.ml_mode matches 1.. if score #ml_other djzc191.tmp matches 1 run scoreboard players set @s djzc191.ml_mode 1
execute unless score @s djzc191.ml_mode matches 1.. if score #ml_other djzc191.tmp matches 2 run scoreboard players set @s djzc191.ml_mode 2

# 校验当前锁定模式是否仍合法
execute if score @s djzc191.ml_mode matches 1 unless score #ml_other djzc191.tmp matches 1 run function djzc191:game/lib_magazine_reset_hand_load
execute if score @s djzc191.ml_mode matches 1 unless score #ml_other djzc191.tmp matches 1 run return 0
execute if score @s djzc191.ml_mode matches 2 if score #ml_other djzc191.tmp matches 0 run function djzc191:game/lib_magazine_reset_hand_load
execute if score @s djzc191.ml_mode matches 2 if score #ml_other djzc191.tmp matches 0 run return 0
execute unless score @s djzc191.ml_mode matches 1..2 run function djzc191:game/lib_magazine_reset_hand_load
execute unless score @s djzc191.ml_mode matches 1..2 run return 0

# 记录槽位与最大容量
execute if score #ml_mhand djzc191.tmp matches 1 run data modify storage djzc191:ml mag_slot set value "weapon.mainhand"
execute if score #ml_mhand djzc191.tmp matches 1 run data modify storage djzc191:ml ammo_slot set value "weapon.offhand"
execute if score #ml_mhand djzc191.tmp matches 2 run data modify storage djzc191:ml mag_slot set value "weapon.offhand"
execute if score #ml_mhand djzc191.tmp matches 2 run data modify storage djzc191:ml ammo_slot set value "weapon.mainhand"
scoreboard players set #ml_max djzc191.tmp 30
execute if score #ml_cal djzc191.tmp matches 2 run scoreboard players set #ml_max djzc191.tmp 5

# 读取当前弹匣耐久损耗 dmg (0=满弹, max=空弹匣)
scoreboard players set #ml_dmg djzc191.tmp 0
execute if score #ml_mhand djzc191.tmp matches 1 if data entity @s SelectedItem.components."minecraft:damage" store result score #ml_dmg djzc191.tmp run data get entity @s SelectedItem.components."minecraft:damage"
execute if score #ml_mhand djzc191.tmp matches 2 if data entity @s equipment.offhand.components."minecraft:damage" store result score #ml_dmg djzc191.tmp run data get entity @s equipment.offhand.components."minecraft:damage"
execute if score #ml_mhand djzc191.tmp matches 2 if data entity @s Inventory[{Slot:-106b}].components."minecraft:damage" store result score #ml_dmg djzc191.tmp run data get entity @s Inventory[{Slot:-106b}].components."minecraft:damage"

# 边界检查：压弹满弹停止 / 退弹空弹停止
execute if score @s djzc191.ml_mode matches 1 if score #ml_dmg djzc191.tmp matches ..0 if score @s djzc191.ml_frame matches 1.. at @s run playsound djzc191:weapon.mag.full player @s ~ ~ ~ 0.65 1.0
execute if score @s djzc191.ml_mode matches 1 if score #ml_dmg djzc191.tmp matches ..0 run function djzc191:game/lib_magazine_reset_hand_load
execute if score @s djzc191.ml_mode matches 1 if score #ml_dmg djzc191.tmp matches ..0 if score #ml_cal djzc191.tmp matches 1 run title @s actionbar {"translate":"djzc191.hud.mag_full","fallback":"弹匣已满 (30/30)","color":"green"}
execute if score @s djzc191.ml_mode matches 1 if score #ml_dmg djzc191.tmp matches ..0 if score #ml_cal djzc191.tmp matches 2 run title @s actionbar {"translate":"djzc191.hud.q201_full","fallback":"QBU-201弹匣已满 (5/5)","color":"green"}
execute if score @s djzc191.ml_mode matches 1 if score #ml_dmg djzc191.tmp matches ..0 run return 0

execute if score @s djzc191.ml_mode matches 2 if score #ml_dmg djzc191.tmp >= #ml_max djzc191.tmp if score @s djzc191.ml_frame matches 1.. at @s run playsound djzc191:weapon.mag.empty player @s ~ ~ ~ 0.65 1.0
execute if score @s djzc191.ml_mode matches 2 if score #ml_dmg djzc191.tmp >= #ml_max djzc191.tmp run function djzc191:game/lib_magazine_reset_hand_load
execute if score @s djzc191.ml_mode matches 2 if score #ml_dmg djzc191.tmp >= #ml_max djzc191.tmp if score #ml_cal djzc191.tmp matches 1 run title @s actionbar {"translate":"djzc191.hud.mag_empty","fallback":"弹匣已空 (0/30)","color":"gray"}
execute if score @s djzc191.ml_mode matches 2 if score #ml_dmg djzc191.tmp >= #ml_max djzc191.tmp if score #ml_cal djzc191.tmp matches 2 run title @s actionbar {"translate":"djzc191.hud.q201_mag_empty","fallback":"12.7mm弹匣已空 (0/5)","color":"gray"}
execute if score @s djzc191.ml_mode matches 2 if score #ml_dmg djzc191.tmp >= #ml_max djzc191.tmp run return 0

# 推进 1..6 帧动画
scoreboard players add @s djzc191.ml_frame 1
execute if score @s djzc191.ml_frame matches 7.. run scoreboard players set @s djzc191.ml_frame 1

# 应用对应压弹或退弹动画帧
execute if score @s djzc191.ml_mode matches 1 run function djzc191:game/lib_magazine_apply_load_frame with storage djzc191:ml
execute if score @s djzc191.ml_mode matches 2 run function djzc191:game/lib_magazine_apply_unload_frame with storage djzc191:ml

# 第 4 帧提交 1 发压弹或退弹
execute if score @s djzc191.ml_mode matches 1 if score @s djzc191.ml_frame matches 4 run function djzc191:game/lib_magazine_commit_one_round with storage djzc191:ml
execute if score @s djzc191.ml_mode matches 2 if score @s djzc191.ml_frame matches 4 run function djzc191:game/lib_magazine_commit_unload_round with storage djzc191:ml
