# 手动测试工具：QBZ-191上膛同步宏实测（需主手持有QBZ-191；会临时写入并自动还原原物品）
# 流程：备份原物品→调chamber_on_macro→读取chambered与flags[5]→调chamber_off_macro→读取→还原原物品→输出PASS/FAIL
execute unless items entity @s weapon.mainhand *[minecraft:custom_data~{djzc191_gun:1b}] run return run tellraw @s {"text":"[上膛宏测试] 请先主手持有QBZ-191","color":"red"}
function djzc191:game/lib_weapon_resolve_hand
data remove storage djzc191:test_item item
data modify storage djzc191:test_item item set from entity @s SelectedItem
scoreboard players set #ch_t_orig djzc191.tmp -1
execute store result score #ch_t_orig djzc191.tmp run data get entity @s SelectedItem.components."minecraft:custom_data".chambered
function djzc191:game/lib_magazine_chamber_on_macro with storage djzc191:hand
scoreboard players set #ch_t_on djzc191.tmp -1
execute store result score #ch_t_on djzc191.tmp run data get entity @s SelectedItem.components."minecraft:custom_data".chambered
scoreboard players set #ch_t_onf5 djzc191.tmp -1
execute store result score #ch_t_onf5 djzc191.tmp run data get entity @s SelectedItem.components."minecraft:custom_model_data".flags[5]
function djzc191:game/lib_magazine_chamber_off_macro with storage djzc191:hand
scoreboard players set #ch_t_off djzc191.tmp -1
execute store result score #ch_t_off djzc191.tmp run data get entity @s SelectedItem.components."minecraft:custom_data".chambered
scoreboard players set #ch_t_offf5 djzc191.tmp -1
execute store result score #ch_t_offf5 djzc191.tmp run data get entity @s SelectedItem.components."minecraft:custom_model_data".flags[5]
kill @e[type=minecraft:item,tag=djzc191_ch_test_restore]
summon minecraft:item ~ ~ ~ {Item:{id:"minecraft:stick",count:1},PickupDelay:32767,Age:5999s,NoGravity:1b,Tags:["djzc191_ch_test_restore"]}
data modify entity @n[tag=djzc191_ch_test_restore] Item set from storage djzc191:test_item item
item replace entity @s weapon.mainhand from entity @n[tag=djzc191_ch_test_restore] contents
kill @n[tag=djzc191_ch_test_restore]
scoreboard players set #ch_t_back djzc191.tmp -1
execute store result score #ch_t_back djzc191.tmp run data get entity @s SelectedItem.components."minecraft:custom_data".chambered
scoreboard players set #ch_t_ok_on djzc191.tmp 0
scoreboard players set #ch_t_ok_off djzc191.tmp 0
scoreboard players set #ch_t_ok_back djzc191.tmp 0
execute if score #ch_t_on djzc191.tmp matches 1 if score #ch_t_onf5 djzc191.tmp matches 0 run scoreboard players set #ch_t_ok_on djzc191.tmp 1
execute if score #ch_t_off djzc191.tmp matches 0 if score #ch_t_offf5 djzc191.tmp matches 1 run scoreboard players set #ch_t_ok_off djzc191.tmp 1
execute if score #ch_t_orig djzc191.tmp = #ch_t_back djzc191.tmp run scoreboard players set #ch_t_ok_back djzc191.tmp 1
tellraw @s [{"text":"[上膛宏测试] 原值 ","color":"aqua","bold":true},{"text":"chambered=","color":"gray"},{"score":{"name":"#ch_t_orig","objective":"djzc191.tmp"}},{"text":" → 上膛后 ","color":"gray"},{"text":"chambered=","color":"gray"},{"score":{"name":"#ch_t_on","objective":"djzc191.tmp"}},{"text":" flags[5]=","color":"gray"},{"score":{"name":"#ch_t_onf5","objective":"djzc191.tmp"}},{"text":" → 未上膛后 ","color":"gray"},{"text":"chambered=","color":"gray"},{"score":{"name":"#ch_t_off","objective":"djzc191.tmp"}},{"text":" flags[5]=","color":"gray"},{"score":{"name":"#ch_t_offf5","objective":"djzc191.tmp"}}]
tellraw @s [{"text":"[上膛宏测试] 结果 ","color":"aqua","bold":true},{"text":"上膛写入=","color":"gray"},{"score":{"name":"#ch_t_ok_on","objective":"djzc191.tmp"}},{"text":" 未上膛写入=","color":"gray"},{"score":{"name":"#ch_t_ok_off","objective":"djzc191.tmp"}},{"text":" 物品还原=","color":"gray"},{"score":{"name":"#ch_t_ok_back","objective":"djzc191.tmp"}},{"text":"（1=PASS，0=FAIL，-1=读取失败）","color":"yellow"}]
data remove storage djzc191:test_item item
