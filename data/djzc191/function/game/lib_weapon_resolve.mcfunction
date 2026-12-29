# 单枪主副手解析宏（with storage djzc191:reg wpn.<id>）：主手优先、副手兜底，写入 $(context) 的 slot / nbt_path / id
$data remove storage $(context) slot
$data remove storage $(context) nbt_path
$data remove storage $(context) id
$execute if items entity @s weapon.mainhand *[minecraft:custom_data~{$(gun_flag):1b}] run data modify storage $(context) slot set value "weapon.mainhand"
$execute if items entity @s weapon.mainhand *[minecraft:custom_data~{$(gun_flag):1b}] run data modify storage $(context) nbt_path set value "SelectedItem"
$execute unless data storage $(context) slot if items entity @s weapon.offhand *[minecraft:custom_data~{$(gun_flag):1b}] run data modify storage $(context) slot set value "weapon.offhand"
$execute unless data storage $(context) nbt_path if items entity @s weapon.offhand *[minecraft:custom_data~{$(gun_flag):1b}] run data modify storage $(context) nbt_path set value "equipment.offhand"
$execute if data storage $(context) slot run data modify storage $(context) id set value "$(id)"
