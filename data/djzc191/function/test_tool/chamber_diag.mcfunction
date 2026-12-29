# 手动测试工具：QBZ-191上膛系统只读诊断（需主手持有QBZ-191），输出武器解析上下文、物品数据与相关计分板
execute unless items entity @s weapon.mainhand *[minecraft:custom_data~{djzc191_gun:1b}] run return run tellraw @s {"text":"[上膛诊断] 请先主手持有QBZ-191","color":"red"}
function djzc191:game/lib_weapon_resolve_hand
data remove storage djzc191:test_diag hand
data modify storage djzc191:test_diag hand set from storage djzc191:hand
data remove storage djzc191:test_diag custom_data
data modify storage djzc191:test_diag custom_data set from entity @s SelectedItem.components."minecraft:custom_data"
data remove storage djzc191:test_diag flags
data modify storage djzc191:test_diag flags set from entity @s SelectedItem.components."minecraft:custom_model_data".flags
data remove storage djzc191:test_diag strings
data modify storage djzc191:test_diag strings set from entity @s SelectedItem.components."minecraft:custom_model_data".strings
scoreboard players set #ch_diag_m djzc191.tmp 0
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{djzc191_gun:1b}] run scoreboard players set #ch_diag_m djzc191.tmp 1
scoreboard players set #ch_diag_c0 djzc191.tmp 0
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{ctrl_mode:0b}] run scoreboard players set #ch_diag_c0 djzc191.tmp 1
scoreboard players set #ch_diag_c1 djzc191.tmp 0
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{ctrl_mode:1b}] run scoreboard players set #ch_diag_c1 djzc191.tmp 1
scoreboard players set #ch_diag_c2 djzc191.tmp 0
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{ctrl_mode:2b}] run scoreboard players set #ch_diag_c2 djzc191.tmp 1
scoreboard players set #ch_diag_ch djzc191.tmp 0
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{chambered:1b}] run scoreboard players set #ch_diag_ch djzc191.tmp 1
scoreboard players set #ch_diag_nm djzc191.tmp 0
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{no_mag:1b}] run scoreboard players set #ch_diag_nm djzc191.tmp 1
scoreboard players set #ch_diag_fm0 djzc191.tmp 0
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{firemode:0b}] run scoreboard players set #ch_diag_fm0 djzc191.tmp 1
scoreboard players set #ch_diag_fm1 djzc191.tmp 0
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{firemode:1b}] run scoreboard players set #ch_diag_fm1 djzc191.tmp 1
scoreboard players set #ch_diag_fm2 djzc191.tmp 0
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{firemode:2b}] run scoreboard players set #ch_diag_fm2 djzc191.tmp 1
tellraw @s [{"text":"[上膛诊断] ","color":"aqua","bold":true},{"text":"hand=","color":"gray"},{"nbt":"hand","storage":"djzc191:test_diag"}]
tellraw @s [{"text":"[上膛诊断] ","color":"aqua","bold":true},{"text":"custom_data=","color":"gray"},{"nbt":"custom_data","storage":"djzc191:test_diag"}]
execute if data storage djzc191:test_diag flags run tellraw @s [{"text":"[上膛诊断] ","color":"aqua","bold":true},{"text":"flags=","color":"gray"},{"nbt":"flags","storage":"djzc191:test_diag"}]
execute if data storage djzc191:test_diag flags unless data storage djzc191:test_diag flags[5] run tellraw @s [{"text":"[上膛诊断] flags只有前5位，没有未上膛位flags[5]","color":"red"}]
execute if data storage djzc191:test_diag strings run tellraw @s [{"text":"[上膛诊断] ","color":"aqua","bold":true},{"text":"strings=","color":"gray"},{"nbt":"strings","storage":"djzc191:test_diag"}]
tellraw @s [{"text":"[上膛诊断] 状态 ","color":"aqua","bold":true},{"text":"state=","color":"gray"},{"score":{"name":"@s","objective":"djzc191.state"}},{"text":" frame=","color":"gray"},{"score":{"name":"@s","objective":"djzc191.frame"}},{"text":" ammo=","color":"gray"},{"score":{"name":"@s","objective":"djzc191.ammo"}},{"text":" ammo_disp=","color":"gray"},{"score":{"name":"@s","objective":"djzc191.ammo_disp"}},{"text":" ch_auto=","color":"gray"},{"score":{"name":"@s","objective":"djzc191.ch_auto"}}]
tellraw @s [{"text":"[上膛诊断] 射击 ","color":"aqua","bold":true},{"text":"firemode=","color":"gray"},{"score":{"name":"@s","objective":"djzc191.firemode"}},{"text":" gas=","color":"gray"},{"score":{"name":"@s","objective":"djzc191.gas"}},{"text":" semi_lock=","color":"gray"},{"score":{"name":"@s","objective":"djzc191.semi_lock"}},{"text":" rpm_cd=","color":"gray"},{"score":{"name":"@s","objective":"djzc191.rpm_cd"}},{"text":" warn_cd=","color":"gray"},{"score":{"name":"@s","objective":"djzc191.warn_cd"}},{"text":" hud_cd=","color":"gray"},{"score":{"name":"@s","objective":"djzc191.hud_cd"}},{"text":" aim_lock=","color":"gray"},{"score":{"name":"@s","objective":"djzc191.aim_lock"}}]
tellraw @s [{"text":"[上膛诊断] 匹配 ","color":"aqua","bold":true},{"text":"gun=","color":"gray"},{"score":{"name":"#ch_diag_m","objective":"djzc191.tmp"}},{"text":" ctrl0=","color":"gray"},{"score":{"name":"#ch_diag_c0","objective":"djzc191.tmp"}},{"text":" ctrl1=","color":"gray"},{"score":{"name":"#ch_diag_c1","objective":"djzc191.tmp"}},{"text":" ctrl2=","color":"gray"},{"score":{"name":"#ch_diag_c2","objective":"djzc191.tmp"}},{"text":" chambered=","color":"gray"},{"score":{"name":"#ch_diag_ch","objective":"djzc191.tmp"}},{"text":" nomag=","color":"gray"},{"score":{"name":"#ch_diag_nm","objective":"djzc191.tmp"}},{"text":" fm0=","color":"gray"},{"score":{"name":"#ch_diag_fm0","objective":"djzc191.tmp"}},{"text":" fm1=","color":"gray"},{"score":{"name":"#ch_diag_fm1","objective":"djzc191.tmp"}},{"text":" fm2=","color":"gray"},{"score":{"name":"#ch_diag_fm2","objective":"djzc191.tmp"}}]
