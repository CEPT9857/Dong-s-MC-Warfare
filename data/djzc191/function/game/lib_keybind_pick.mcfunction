$execute if score #kb_gtype djzc191.tmp matches 0 if items entity @s weapon.mainhand *[minecraft:custom_data~{$(gun_flag):1b}] run data modify storage djzc191:kb_ui slot set value "weapon.mainhand"
$execute if score #kb_gtype djzc191.tmp matches 0 if items entity @s weapon.mainhand *[minecraft:custom_data~{$(gun_flag):1b}] run data modify storage djzc191:kb_ui nbt_path set value "SelectedItem"
$execute if score #kb_gtype djzc191.tmp matches 0 if items entity @s weapon.mainhand *[minecraft:custom_data~{$(gun_flag):1b}] run scoreboard players set #kb_gtype djzc191.tmp $(code)
$execute if score #kb_gtype djzc191.tmp matches 0 if items entity @s weapon.offhand *[minecraft:custom_data~{$(gun_flag):1b}] run data modify storage djzc191:kb_ui slot set value "weapon.offhand"
$execute if score #kb_gtype djzc191.tmp matches 0 if items entity @s weapon.offhand *[minecraft:custom_data~{$(gun_flag):1b}] run data modify storage djzc191:kb_ui nbt_path set value "equipment.offhand"
$execute if score #kb_gtype djzc191.tmp matches 0 if items entity @s weapon.offhand *[minecraft:custom_data~{$(gun_flag):1b}] run scoreboard players set #kb_gtype djzc191.tmp $(code)
$execute if score #kb_gtype djzc191.tmp matches $(code) run data modify storage djzc191:kb_ui def set from storage djzc191:reg wpn.$(id)
