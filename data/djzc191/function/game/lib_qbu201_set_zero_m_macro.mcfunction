execute unless data storage djzc191:q201_z_args {slot:"weapon.mainhand",nbt_path:"SelectedItem"} unless data storage djzc191:q201_z_args {slot:"weapon.offhand",nbt_path:"equipment.offhand"} run return 0
scoreboard players set #guard_num djzc191.tmp -1
execute store result score #guard_num djzc191.tmp run data get storage djzc191:q201_z_args z_val
execute unless score #guard_num djzc191.tmp matches 100..1500 run return 0
$data modify storage djzc191:q201_z item set from entity @s $(nbt_path)
$data modify storage djzc191:q201_z item.components."minecraft:custom_data".zero_m set value $(z_val)
summon minecraft:item ~ ~ ~ {Item:{id:"minecraft:stick",count:1},PickupDelay:32767,Age:5999s,NoGravity:1b,Tags:["djzc191_q201_z"]}
data modify entity @n[tag=djzc191_q201_z] Item set from storage djzc191:q201_z item
$item replace entity @s $(slot) from entity @n[tag=djzc191_q201_z] contents
kill @n[tag=djzc191_q201_z]
