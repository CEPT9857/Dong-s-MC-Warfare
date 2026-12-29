# 读取当前持握 QBU-201 的 scope、zoom_mode、no_mag、stock_fold、bipod、safety、chambered 状态并同步基底、组件与 8 位模型旗标
execute unless data storage djzc191:q201_hand {slot:"weapon.mainhand",nbt_path:"SelectedItem"} unless data storage djzc191:q201_hand {slot:"weapon.offhand",nbt_path:"equipment.offhand"} run return 0
scoreboard players set #q201_sc djzc191.tmp 1
$execute if items entity @s $(slot) *[minecraft:custom_data~{scope:0b}] run scoreboard players set #q201_sc djzc191.tmp 0
$execute if items entity @s $(slot) *[minecraft:custom_data~{scope:2b}] run scoreboard players set #q201_sc djzc191.tmp 2
scoreboard players set #q201_lowz djzc191.tmp 0
$execute if items entity @s $(slot) *[minecraft:custom_data~{zoom_mode:1b}] run scoreboard players set #q201_lowz djzc191.tmp 1
scoreboard players set #q201_nm djzc191.tmp 0
$execute if items entity @s $(slot) *[minecraft:custom_data~{no_mag:1b}] run scoreboard players set #q201_nm djzc191.tmp 1
scoreboard players set #q201_stf djzc191.tmp 0
$execute if items entity @s $(slot) *[minecraft:custom_data~{stock_fold:1b}] run scoreboard players set #q201_stf djzc191.tmp 1
scoreboard players set #q201_bp djzc191.tmp 0
$execute if items entity @s $(slot) *[minecraft:custom_data~{bipod:1b}] run scoreboard players set #q201_bp djzc191.tmp 1
scoreboard players set #q201_sfoff djzc191.tmp 1
$execute if items entity @s $(slot) *[minecraft:custom_data~{safety:1b}] run scoreboard players set #q201_sfoff djzc191.tmp 0
scoreboard players set #q201_ch djzc191.tmp 1
$execute if items entity @s $(slot) *[minecraft:custom_data~{chambered:1b}] run scoreboard players set #q201_ch djzc191.tmp 0

# 构建换基底物品（默认 stick + toot_horn 举手 consumable，与 QBZ-191 一致；智能镜 10× 切换为 spyglass）
$data modify storage djzc191:q201_swap item set from entity @s $(nbt_path)
data modify storage djzc191:q201_swap item.id set value "minecraft:stick"
data modify storage djzc191:q201_swap item.components."minecraft:use_effects" set value {can_sprint:1b,speed_multiplier:0.85f,interact_vibrations:0b}
data modify storage djzc191:q201_swap item.components."minecraft:custom_data".scope set value 0b
execute store result storage djzc191:q201_swap item.components."minecraft:custom_data".scope byte 1 run scoreboard players get #q201_sc djzc191.tmp
data modify storage djzc191:q201_swap item.components."minecraft:custom_data".no_mag set value 0b
execute store result storage djzc191:q201_swap item.components."minecraft:custom_data".no_mag byte 1 run scoreboard players get #q201_nm djzc191.tmp
data modify storage djzc191:q201_swap item.components."minecraft:custom_model_data".flags set value []
execute if score #q201_sc djzc191.tmp matches 1 run data modify storage djzc191:q201_swap item.components."minecraft:custom_model_data".flags append value 1b
execute unless score #q201_sc djzc191.tmp matches 1 run data modify storage djzc191:q201_swap item.components."minecraft:custom_model_data".flags append value 0b
execute if score #q201_nm djzc191.tmp matches 1 run data modify storage djzc191:q201_swap item.components."minecraft:custom_model_data".flags append value 1b
execute unless score #q201_nm djzc191.tmp matches 1 run data modify storage djzc191:q201_swap item.components."minecraft:custom_model_data".flags append value 0b
execute if score #q201_sc djzc191.tmp matches 2 run data modify storage djzc191:q201_swap item.components."minecraft:custom_model_data".flags append value 1b
execute unless score #q201_sc djzc191.tmp matches 2 run data modify storage djzc191:q201_swap item.components."minecraft:custom_model_data".flags append value 0b
execute if score #q201_stf djzc191.tmp matches 1 run data modify storage djzc191:q201_swap item.components."minecraft:custom_model_data".flags append value 1b
execute unless score #q201_stf djzc191.tmp matches 1 run data modify storage djzc191:q201_swap item.components."minecraft:custom_model_data".flags append value 0b
execute if score #q201_bp djzc191.tmp matches 1 run data modify storage djzc191:q201_swap item.components."minecraft:custom_model_data".flags append value 1b
execute unless score #q201_bp djzc191.tmp matches 1 run data modify storage djzc191:q201_swap item.components."minecraft:custom_model_data".flags append value 0b
execute if score #q201_sfoff djzc191.tmp matches 1 run data modify storage djzc191:q201_swap item.components."minecraft:custom_model_data".flags append value 1b
execute unless score #q201_sfoff djzc191.tmp matches 1 run data modify storage djzc191:q201_swap item.components."minecraft:custom_model_data".flags append value 0b
execute if score #q201_lowz djzc191.tmp matches 1 run data modify storage djzc191:q201_swap item.components."minecraft:custom_model_data".flags append value 1b
execute unless score #q201_lowz djzc191.tmp matches 1 run data modify storage djzc191:q201_swap item.components."minecraft:custom_model_data".flags append value 0b
execute if score #q201_ch djzc191.tmp matches 1 run data modify storage djzc191:q201_swap item.components."minecraft:custom_model_data".flags append value 1b
execute unless score #q201_ch djzc191.tmp matches 1 run data modify storage djzc191:q201_swap item.components."minecraft:custom_model_data".flags append value 0b

# 智能加热瞄具 (scope=1)：高倍 10× (spyglass 0.2f)，低倍 2× (stick 广角 0.45f)；QMK-171A 3× (stick 0.5f)
execute if score #q201_sc djzc191.tmp matches 1 if score #q201_lowz djzc191.tmp matches 0 run data modify storage djzc191:q201_swap item.id set value "minecraft:spyglass"
execute if score #q201_sc djzc191.tmp matches 1 if score #q201_lowz djzc191.tmp matches 0 run data modify storage djzc191:q201_swap item.components."minecraft:use_effects".speed_multiplier set value 0.2f
execute if score #q201_sc djzc191.tmp matches 1 if score #q201_lowz djzc191.tmp matches 1 run data modify storage djzc191:q201_swap item.components."minecraft:use_effects".speed_multiplier set value 0.45f
execute if score #q201_sc djzc191.tmp matches 2 run data modify storage djzc191:q201_swap item.components."minecraft:use_effects".speed_multiplier set value 0.5f
data modify storage djzc191:q201_swap item.components."minecraft:consumable" set value {consume_seconds:999999.0f,animation:"toot_horn",has_consume_particles:0b}
execute if score #q201_sc djzc191.tmp matches 1 if score #q201_lowz djzc191.tmp matches 0 run data remove storage djzc191:q201_swap item.components."minecraft:consumable"

# 清理可能残留的换基底中转实体，确保换回的是本次生成的物品
kill @e[tag=djzc191_q201_swap]
summon minecraft:item ~ ~ ~ {Item:{id:"minecraft:stick",count:1},PickupDelay:32767,Age:5999s,NoGravity:1b,Tags:["djzc191_q201_swap"]}
data modify entity @n[tag=djzc191_q201_swap,limit=1] Item set from storage djzc191:q201_swap item
$item replace entity @s $(slot) from entity @n[tag=djzc191_q201_swap,limit=1] contents
kill @n[tag=djzc191_q201_swap,limit=1]
