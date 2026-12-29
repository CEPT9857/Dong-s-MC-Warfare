# 同步 QBZ-191 custom_data.chambered 与 custom_model_data.flags[5]（保留原 0..4 号配件/无弹匣旗标，未上膛时枪栓层切后拉模型）
execute unless data storage djzc191:qbz_ch_args {slot:"weapon.mainhand",nbt_path:"SelectedItem"} unless data storage djzc191:qbz_ch_args {slot:"weapon.offhand",nbt_path:"equipment.offhand"} run return 0
execute unless data storage djzc191:qbz_ch_args {ch_byte:0} unless data storage djzc191:qbz_ch_args {ch_byte:1} run return 0
execute unless data storage djzc191:qbz_ch_args {ch_bool:"true"} unless data storage djzc191:qbz_ch_args {ch_bool:"false"} run return 0
$data modify storage djzc191:qbz_ch item set from entity @s $(nbt_path)
$data modify storage djzc191:qbz_ch item.components."minecraft:custom_data".chambered set value $(ch_byte)b
data modify storage djzc191:qbz_ch f0 set value false
data modify storage djzc191:qbz_ch f1 set value false
data modify storage djzc191:qbz_ch f2 set value false
data modify storage djzc191:qbz_ch f3 set value false
data modify storage djzc191:qbz_ch f4 set value false
data modify storage djzc191:qbz_ch f0 set from storage djzc191:qbz_ch item.components."minecraft:custom_model_data".flags[0]
data modify storage djzc191:qbz_ch f1 set from storage djzc191:qbz_ch item.components."minecraft:custom_model_data".flags[1]
data modify storage djzc191:qbz_ch f2 set from storage djzc191:qbz_ch item.components."minecraft:custom_model_data".flags[2]
data modify storage djzc191:qbz_ch f3 set from storage djzc191:qbz_ch item.components."minecraft:custom_model_data".flags[3]
data modify storage djzc191:qbz_ch f4 set from storage djzc191:qbz_ch item.components."minecraft:custom_model_data".flags[4]
data modify storage djzc191:qbz_ch item.components."minecraft:custom_model_data".flags set value [false,false,false,false,false,false]
data modify storage djzc191:qbz_ch item.components."minecraft:custom_model_data".flags[0] set from storage djzc191:qbz_ch f0
data modify storage djzc191:qbz_ch item.components."minecraft:custom_model_data".flags[1] set from storage djzc191:qbz_ch f1
data modify storage djzc191:qbz_ch item.components."minecraft:custom_model_data".flags[2] set from storage djzc191:qbz_ch f2
data modify storage djzc191:qbz_ch item.components."minecraft:custom_model_data".flags[3] set from storage djzc191:qbz_ch f3
data modify storage djzc191:qbz_ch item.components."minecraft:custom_model_data".flags[4] set from storage djzc191:qbz_ch f4
$data modify storage djzc191:qbz_ch item.components."minecraft:custom_model_data".flags[5] set value $(ch_bool)
summon minecraft:item ~ ~ ~ {Item:{id:"minecraft:stick",count:1},PickupDelay:32767,Age:5999s,NoGravity:1b,Tags:["djzc191_qbz_ch"]}
data modify entity @n[tag=djzc191_qbz_ch] Item set from storage djzc191:qbz_ch item
$item replace entity @s $(slot) from entity @n[tag=djzc191_qbz_ch] contents
kill @n[tag=djzc191_qbz_ch]
