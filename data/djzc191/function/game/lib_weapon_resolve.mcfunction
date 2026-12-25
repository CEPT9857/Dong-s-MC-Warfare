# 单枪主副手解析宏（with storage djzc191:reg wpn.<id>）：主手优先、副手兜底，写入 $(ctx) 的 slot / nbt_path / id
$data remove storage $(ctx) slot
$data remove storage $(ctx) nbt_path
$data remove storage $(ctx) id
$execute if items entity @s weapon.mainhand *[minecraft:custom_data~{$(gun_flag):1b}] run data modify storage $(ctx) slot set value "weapon.mainhand"
$execute if items entity @s weapon.mainhand *[minecraft:custom_data~{$(gun_flag):1b}] run data modify storage $(ctx) nbt_path set value "SelectedItem"
$execute unless data storage $(ctx) slot if items entity @s weapon.offhand *[minecraft:custom_data~{$(gun_flag):1b}] run data modify storage $(ctx) slot set value "weapon.offhand"
$execute unless data storage $(ctx) nbt_path if items entity @s weapon.offhand *[minecraft:custom_data~{$(gun_flag):1b}] run data modify storage $(ctx) nbt_path set value "equipment.offhand"
$execute if data storage $(ctx) slot run data modify storage $(ctx) id set value "$(id)"
