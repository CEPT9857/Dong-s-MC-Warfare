# 同步 QBZ-191 custom_data.no_mag 与 custom_model_data.flags[4]（保留原 0..3 号配件旗标与 flags[5] 未上膛旗标，隐藏弹匣层）
execute unless data storage djzc191:qbz_nm_args {slot:"weapon.mainhand",nbt_path:"SelectedItem"} unless data storage djzc191:qbz_nm_args {slot:"weapon.offhand",nbt_path:"equipment.offhand"} run return 0
execute unless data storage djzc191:qbz_nm_args {nm_byte:0} unless data storage djzc191:qbz_nm_args {nm_byte:1} run return 0
execute unless data storage djzc191:qbz_nm_args {nm_bool:"true"} unless data storage djzc191:qbz_nm_args {nm_bool:"false"} run return 0
$data modify storage djzc191:qbz_nm item set from entity @s $(nbt_path)
$data modify storage djzc191:qbz_nm item.components."minecraft:custom_data".no_mag set value $(nm_byte)b
data modify storage djzc191:qbz_nm f0 set from storage djzc191:qbz_nm item.components."minecraft:custom_model_data".flags[0]
data modify storage djzc191:qbz_nm f1 set from storage djzc191:qbz_nm item.components."minecraft:custom_model_data".flags[1]
data modify storage djzc191:qbz_nm f2 set from storage djzc191:qbz_nm item.components."minecraft:custom_model_data".flags[2]
data modify storage djzc191:qbz_nm f3 set from storage djzc191:qbz_nm item.components."minecraft:custom_model_data".flags[3]
data modify storage djzc191:qbz_nm f5 set value false
data modify storage djzc191:qbz_nm f5 set from storage djzc191:qbz_nm item.components."minecraft:custom_model_data".flags[5]
data modify storage djzc191:qbz_nm item.components."minecraft:custom_model_data".flags set value [false,false,false,false,false,false]
data modify storage djzc191:qbz_nm item.components."minecraft:custom_model_data".flags[0] set from storage djzc191:qbz_nm f0
data modify storage djzc191:qbz_nm item.components."minecraft:custom_model_data".flags[1] set from storage djzc191:qbz_nm f1
data modify storage djzc191:qbz_nm item.components."minecraft:custom_model_data".flags[2] set from storage djzc191:qbz_nm f2
data modify storage djzc191:qbz_nm item.components."minecraft:custom_model_data".flags[3] set from storage djzc191:qbz_nm f3
$data modify storage djzc191:qbz_nm item.components."minecraft:custom_model_data".flags[4] set value $(nm_bool)
data modify storage djzc191:qbz_nm item.components."minecraft:custom_model_data".flags[5] set from storage djzc191:qbz_nm f5
summon minecraft:item ~ ~ ~ {Item:{id:"minecraft:stick",count:1},PickupDelay:32767,Age:5999s,NoGravity:1b,Tags:["djzc191_qbz_nm"]}
data modify entity @n[tag=djzc191_qbz_nm] Item set from storage djzc191:qbz_nm item
$item replace entity @s $(slot) from entity @n[tag=djzc191_qbz_nm] contents
kill @n[tag=djzc191_qbz_nm]
