data remove storage djzc191:kb_ui slot
data remove storage djzc191:kb_ui nbt_path
data remove storage djzc191:kb_ui def
scoreboard players set #kb_gtype djzc191.tmp 0
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{djzc191_qbu201:1b}] run scoreboard players set #kb_gtype djzc191.tmp 201
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{djzc191_qbu201:1b}] run data modify storage djzc191:kb_ui slot set value "weapon.mainhand"
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{djzc191_qbu201:1b}] run data modify storage djzc191:kb_ui nbt_path set value "SelectedItem"
execute if score #kb_gtype djzc191.tmp matches 0 if items entity @s weapon.offhand *[minecraft:custom_data~{djzc191_qbu201:1b}] run scoreboard players set #kb_gtype djzc191.tmp 201
execute if score #kb_gtype djzc191.tmp matches 201 unless data storage djzc191:kb_ui slot run data modify storage djzc191:kb_ui slot set value "weapon.offhand"
execute if score #kb_gtype djzc191.tmp matches 201 unless data storage djzc191:kb_ui nbt_path run data modify storage djzc191:kb_ui nbt_path set value "equipment.offhand"
execute if score #kb_gtype djzc191.tmp matches 0 if items entity @s weapon.mainhand *[minecraft:custom_data~{djzc191_gun:1b}] run scoreboard players set #kb_gtype djzc191.tmp 191
execute if score #kb_gtype djzc191.tmp matches 191 unless data storage djzc191:kb_ui slot run data modify storage djzc191:kb_ui slot set value "weapon.mainhand"
execute if score #kb_gtype djzc191.tmp matches 191 unless data storage djzc191:kb_ui nbt_path run data modify storage djzc191:kb_ui nbt_path set value "SelectedItem"
execute if score #kb_gtype djzc191.tmp matches 0 if items entity @s weapon.offhand *[minecraft:custom_data~{djzc191_gun:1b}] run scoreboard players set #kb_gtype djzc191.tmp 191
execute if score #kb_gtype djzc191.tmp matches 191 unless data storage djzc191:kb_ui slot run data modify storage djzc191:kb_ui slot set value "weapon.offhand"
execute if score #kb_gtype djzc191.tmp matches 191 unless data storage djzc191:kb_ui nbt_path run data modify storage djzc191:kb_ui nbt_path set value "equipment.offhand"
# 拷贝该枪注册表元数据到 kb_ui.def（名称/子键位默认值/展示文案）
execute if score #kb_gtype djzc191.tmp matches 201 run data modify storage djzc191:kb_ui def set from storage djzc191:reg wpn.qbu201
execute if score #kb_gtype djzc191.tmp matches 191 run data modify storage djzc191:kb_ui def set from storage djzc191:reg wpn.qbz191
