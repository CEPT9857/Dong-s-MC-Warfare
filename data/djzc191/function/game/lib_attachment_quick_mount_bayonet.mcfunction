# 手持独立 QKC-191 刺刀按 Shift+A+D 快速上刺刀（纯计分板状态 + 零漏洞双重原子校验）
scoreboard players set #qm_found djzc191.tmp 0
scoreboard players set #qm_has_any_gun djzc191.tmp 0
scoreboard players set #qm_bayo_hand djzc191.tmp 0
data modify storage djzc191:qm bayo_slot set value ""
data modify storage djzc191:qm gun_slot set value ""

# 1. 锁定当前手持的刺刀槽位（1=主手优先，2=副手）
execute if items entity @s weapon.offhand *[minecraft:custom_data~{djzc191_bayonet:1b}] run scoreboard players set #qm_bayo_hand djzc191.tmp 2
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{djzc191_bayonet:1b}] run scoreboard players set #qm_bayo_hand djzc191.tmp 1
execute if score #qm_bayo_hand djzc191.tmp matches 0 run return 0
execute if score #qm_bayo_hand djzc191.tmp matches 1 run data modify storage djzc191:qm bayo_slot set value "weapon.mainhand"
execute if score #qm_bayo_hand djzc191.tmp matches 2 run data modify storage djzc191:qm bayo_slot set value "weapon.offhand"

# 2. 按确定性顺序搜索第一把未装刺刀的 QBZ-191（异手优先 -> 快捷栏0..8 -> 背包0..26）
execute if score #qm_bayo_hand djzc191.tmp matches 1 if items entity @s weapon.offhand *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run data modify storage djzc191:qm gun_slot set value "weapon.offhand"
execute if score #qm_bayo_hand djzc191.tmp matches 1 if items entity @s weapon.offhand *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run scoreboard players set #qm_found djzc191.tmp 1
execute if score #qm_bayo_hand djzc191.tmp matches 2 if items entity @s weapon.mainhand *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run data modify storage djzc191:qm gun_slot set value "weapon.mainhand"
execute if score #qm_bayo_hand djzc191.tmp matches 2 if items entity @s weapon.mainhand *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run scoreboard players set #qm_found djzc191.tmp 1
execute if score #qm_found djzc191.tmp matches 0 if items entity @s hotbar.0 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run data modify storage djzc191:qm gun_slot set value "hotbar.0"
execute if score #qm_found djzc191.tmp matches 0 if items entity @s hotbar.0 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run scoreboard players set #qm_found djzc191.tmp 1
execute if score #qm_found djzc191.tmp matches 0 if items entity @s hotbar.1 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run data modify storage djzc191:qm gun_slot set value "hotbar.1"
execute if score #qm_found djzc191.tmp matches 0 if items entity @s hotbar.1 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run scoreboard players set #qm_found djzc191.tmp 1
execute if score #qm_found djzc191.tmp matches 0 if items entity @s hotbar.2 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run data modify storage djzc191:qm gun_slot set value "hotbar.2"
execute if score #qm_found djzc191.tmp matches 0 if items entity @s hotbar.2 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run scoreboard players set #qm_found djzc191.tmp 1
execute if score #qm_found djzc191.tmp matches 0 if items entity @s hotbar.3 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run data modify storage djzc191:qm gun_slot set value "hotbar.3"
execute if score #qm_found djzc191.tmp matches 0 if items entity @s hotbar.3 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run scoreboard players set #qm_found djzc191.tmp 1
execute if score #qm_found djzc191.tmp matches 0 if items entity @s hotbar.4 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run data modify storage djzc191:qm gun_slot set value "hotbar.4"
execute if score #qm_found djzc191.tmp matches 0 if items entity @s hotbar.4 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run scoreboard players set #qm_found djzc191.tmp 1
execute if score #qm_found djzc191.tmp matches 0 if items entity @s hotbar.5 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run data modify storage djzc191:qm gun_slot set value "hotbar.5"
execute if score #qm_found djzc191.tmp matches 0 if items entity @s hotbar.5 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run scoreboard players set #qm_found djzc191.tmp 1
execute if score #qm_found djzc191.tmp matches 0 if items entity @s hotbar.6 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run data modify storage djzc191:qm gun_slot set value "hotbar.6"
execute if score #qm_found djzc191.tmp matches 0 if items entity @s hotbar.6 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run scoreboard players set #qm_found djzc191.tmp 1
execute if score #qm_found djzc191.tmp matches 0 if items entity @s hotbar.7 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run data modify storage djzc191:qm gun_slot set value "hotbar.7"
execute if score #qm_found djzc191.tmp matches 0 if items entity @s hotbar.7 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run scoreboard players set #qm_found djzc191.tmp 1
execute if score #qm_found djzc191.tmp matches 0 if items entity @s hotbar.8 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run data modify storage djzc191:qm gun_slot set value "hotbar.8"
execute if score #qm_found djzc191.tmp matches 0 if items entity @s hotbar.8 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run scoreboard players set #qm_found djzc191.tmp 1
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.0 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run data modify storage djzc191:qm gun_slot set value "inventory.0"
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.0 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run scoreboard players set #qm_found djzc191.tmp 1
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.1 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run data modify storage djzc191:qm gun_slot set value "inventory.1"
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.1 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run scoreboard players set #qm_found djzc191.tmp 1
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.2 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run data modify storage djzc191:qm gun_slot set value "inventory.2"
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.2 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run scoreboard players set #qm_found djzc191.tmp 1
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.3 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run data modify storage djzc191:qm gun_slot set value "inventory.3"
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.3 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run scoreboard players set #qm_found djzc191.tmp 1
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.4 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run data modify storage djzc191:qm gun_slot set value "inventory.4"
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.4 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run scoreboard players set #qm_found djzc191.tmp 1
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.5 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run data modify storage djzc191:qm gun_slot set value "inventory.5"
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.5 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run scoreboard players set #qm_found djzc191.tmp 1
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.6 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run data modify storage djzc191:qm gun_slot set value "inventory.6"
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.6 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run scoreboard players set #qm_found djzc191.tmp 1
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.7 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run data modify storage djzc191:qm gun_slot set value "inventory.7"
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.7 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run scoreboard players set #qm_found djzc191.tmp 1
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.8 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run data modify storage djzc191:qm gun_slot set value "inventory.8"
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.8 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run scoreboard players set #qm_found djzc191.tmp 1
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.9 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run data modify storage djzc191:qm gun_slot set value "inventory.9"
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.9 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run scoreboard players set #qm_found djzc191.tmp 1
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.10 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run data modify storage djzc191:qm gun_slot set value "inventory.10"
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.10 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run scoreboard players set #qm_found djzc191.tmp 1
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.11 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run data modify storage djzc191:qm gun_slot set value "inventory.11"
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.11 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run scoreboard players set #qm_found djzc191.tmp 1
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.12 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run data modify storage djzc191:qm gun_slot set value "inventory.12"
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.12 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run scoreboard players set #qm_found djzc191.tmp 1
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.13 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run data modify storage djzc191:qm gun_slot set value "inventory.13"
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.13 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run scoreboard players set #qm_found djzc191.tmp 1
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.14 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run data modify storage djzc191:qm gun_slot set value "inventory.14"
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.14 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run scoreboard players set #qm_found djzc191.tmp 1
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.15 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run data modify storage djzc191:qm gun_slot set value "inventory.15"
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.15 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run scoreboard players set #qm_found djzc191.tmp 1
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.16 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run data modify storage djzc191:qm gun_slot set value "inventory.16"
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.16 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run scoreboard players set #qm_found djzc191.tmp 1
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.17 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run data modify storage djzc191:qm gun_slot set value "inventory.17"
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.17 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run scoreboard players set #qm_found djzc191.tmp 1
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.18 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run data modify storage djzc191:qm gun_slot set value "inventory.18"
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.18 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run scoreboard players set #qm_found djzc191.tmp 1
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.19 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run data modify storage djzc191:qm gun_slot set value "inventory.19"
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.19 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run scoreboard players set #qm_found djzc191.tmp 1
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.20 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run data modify storage djzc191:qm gun_slot set value "inventory.20"
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.20 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run scoreboard players set #qm_found djzc191.tmp 1
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.21 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run data modify storage djzc191:qm gun_slot set value "inventory.21"
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.21 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run scoreboard players set #qm_found djzc191.tmp 1
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.22 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run data modify storage djzc191:qm gun_slot set value "inventory.22"
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.22 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run scoreboard players set #qm_found djzc191.tmp 1
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.23 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run data modify storage djzc191:qm gun_slot set value "inventory.23"
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.23 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run scoreboard players set #qm_found djzc191.tmp 1
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.24 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run data modify storage djzc191:qm gun_slot set value "inventory.24"
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.24 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run scoreboard players set #qm_found djzc191.tmp 1
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.25 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run data modify storage djzc191:qm gun_slot set value "inventory.25"
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.25 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run scoreboard players set #qm_found djzc191.tmp 1
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.26 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run data modify storage djzc191:qm gun_slot set value "inventory.26"
execute if score #qm_found djzc191.tmp matches 0 if items entity @s inventory.26 *[minecraft:custom_data~{djzc191_gun:1b,bayonet:0b}] run scoreboard players set #qm_found djzc191.tmp 1

# 3. 未找到可装配步枪时给出明确提示，绝不消耗刺刀
execute if score #qm_found djzc191.tmp matches 0 store result score #qm_has_any_gun djzc191.tmp run clear @s *[minecraft:custom_data~{djzc191_gun:1b}] 0
execute if score #qm_found djzc191.tmp matches 0 at @s run playsound djzc191:ui.gunsmith.deny player @s ~ ~ ~ 0.85 1.0
execute if score #qm_found djzc191.tmp matches 0 if score #qm_has_any_gun djzc191.tmp matches 1.. run tellraw @s ["",{"text":"[QKC-191] ","color":"gold","bold":true},{"translate":"djzc191.msg.bayonet.all_mounted","fallback":"背包中的QBZ-191均已装配刺刀。","color":"yellow"}]
execute if score #qm_found djzc191.tmp matches 0 if score #qm_has_any_gun djzc191.tmp matches ..0 run tellraw @s ["",{"text":"[QKC-191] ","color":"gold","bold":true},{"translate":"djzc191.msg.bayonet.no_rifle","fallback":"背包中未找到QBZ-191步枪。","color":"red"}]
execute if score #qm_found djzc191.tmp matches 0 run return 0

# 4. 双重原子提交：同函数二次校验双槽位无误后同步扣刀+装刺刀
function djzc191:game/lib_attachment_quick_mount_commit with storage djzc191:qm
