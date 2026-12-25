# 统一弹匣扫描宏（with storage djzc191:reg wpn.<id>）：另一只手(副手/主手)优先 → 背包余弹多者优先 → 空弹匣兜底
execute unless data storage djzc191:reg wpn.qbz191{gun_flag:"djzc191_gun",mag_flag:"djzc191_mag",mag_size:30} run return 0
execute unless data storage djzc191:reg wpn.qbu201{gun_flag:"djzc191_qbu201",mag_flag:"djzc191_qbu201_mag",mag_size:5} run return 0
scoreboard players set #mag_found djzc191.tmp 0
scoreboard players set #mag_best_rem djzc191.tmp -1
scoreboard players set #hand_is_main djzc191.tmp 0
data modify storage djzc191:mag best_slot set value ""

# 1. 最高优先级：另一只手（主手持枪查副手；副手持枪查主手）
$execute if items entity @s weapon.mainhand *[minecraft:custom_data~{$(gun_flag):1b}] run scoreboard players set #hand_is_main djzc191.tmp 1
$execute if score #hand_is_main djzc191.tmp matches 1 if items entity @s weapon.offhand *[minecraft:custom_data~{$(mag_flag):1b}] run function djzc191:game/lib_magazine_check_offhand {cap:$(mag_size)}
$execute if score #hand_is_main djzc191.tmp matches 0 if items entity @s weapon.offhand *[minecraft:custom_data~{$(gun_flag):1b}] if items entity @s weapon.mainhand *[minecraft:custom_data~{$(mag_flag):1b}] run function djzc191:game/lib_magazine_check_mainhand {cap:$(mag_size)}
execute if score #mag_found djzc191.tmp matches 1 run return 0

# 2. 次优先级：遍历背包全部 36 格（hotbar.0..8 -> inventory.0..26），挑选剩余弹药最多的弹匣（空弹匣亦可兜底）
$execute if items entity @s hotbar.0 *[minecraft:custom_data~{$(mag_flag):1b}] run function djzc191:game/lib_magazine_check_inv_slot {slot:"hotbar.0",inv_idx:0,cap:$(mag_size)}
$execute if items entity @s hotbar.1 *[minecraft:custom_data~{$(mag_flag):1b}] run function djzc191:game/lib_magazine_check_inv_slot {slot:"hotbar.1",inv_idx:1,cap:$(mag_size)}
$execute if items entity @s hotbar.2 *[minecraft:custom_data~{$(mag_flag):1b}] run function djzc191:game/lib_magazine_check_inv_slot {slot:"hotbar.2",inv_idx:2,cap:$(mag_size)}
$execute if items entity @s hotbar.3 *[minecraft:custom_data~{$(mag_flag):1b}] run function djzc191:game/lib_magazine_check_inv_slot {slot:"hotbar.3",inv_idx:3,cap:$(mag_size)}
$execute if items entity @s hotbar.4 *[minecraft:custom_data~{$(mag_flag):1b}] run function djzc191:game/lib_magazine_check_inv_slot {slot:"hotbar.4",inv_idx:4,cap:$(mag_size)}
$execute if items entity @s hotbar.5 *[minecraft:custom_data~{$(mag_flag):1b}] run function djzc191:game/lib_magazine_check_inv_slot {slot:"hotbar.5",inv_idx:5,cap:$(mag_size)}
$execute if items entity @s hotbar.6 *[minecraft:custom_data~{$(mag_flag):1b}] run function djzc191:game/lib_magazine_check_inv_slot {slot:"hotbar.6",inv_idx:6,cap:$(mag_size)}
$execute if items entity @s hotbar.7 *[minecraft:custom_data~{$(mag_flag):1b}] run function djzc191:game/lib_magazine_check_inv_slot {slot:"hotbar.7",inv_idx:7,cap:$(mag_size)}
$execute if items entity @s hotbar.8 *[minecraft:custom_data~{$(mag_flag):1b}] run function djzc191:game/lib_magazine_check_inv_slot {slot:"hotbar.8",inv_idx:8,cap:$(mag_size)}
$execute if items entity @s inventory.0 *[minecraft:custom_data~{$(mag_flag):1b}] run function djzc191:game/lib_magazine_check_inv_slot {slot:"inventory.0",inv_idx:9,cap:$(mag_size)}
$execute if items entity @s inventory.1 *[minecraft:custom_data~{$(mag_flag):1b}] run function djzc191:game/lib_magazine_check_inv_slot {slot:"inventory.1",inv_idx:10,cap:$(mag_size)}
$execute if items entity @s inventory.2 *[minecraft:custom_data~{$(mag_flag):1b}] run function djzc191:game/lib_magazine_check_inv_slot {slot:"inventory.2",inv_idx:11,cap:$(mag_size)}
$execute if items entity @s inventory.3 *[minecraft:custom_data~{$(mag_flag):1b}] run function djzc191:game/lib_magazine_check_inv_slot {slot:"inventory.3",inv_idx:12,cap:$(mag_size)}
$execute if items entity @s inventory.4 *[minecraft:custom_data~{$(mag_flag):1b}] run function djzc191:game/lib_magazine_check_inv_slot {slot:"inventory.4",inv_idx:13,cap:$(mag_size)}
$execute if items entity @s inventory.5 *[minecraft:custom_data~{$(mag_flag):1b}] run function djzc191:game/lib_magazine_check_inv_slot {slot:"inventory.5",inv_idx:14,cap:$(mag_size)}
$execute if items entity @s inventory.6 *[minecraft:custom_data~{$(mag_flag):1b}] run function djzc191:game/lib_magazine_check_inv_slot {slot:"inventory.6",inv_idx:15,cap:$(mag_size)}
$execute if items entity @s inventory.7 *[minecraft:custom_data~{$(mag_flag):1b}] run function djzc191:game/lib_magazine_check_inv_slot {slot:"inventory.7",inv_idx:16,cap:$(mag_size)}
$execute if items entity @s inventory.8 *[minecraft:custom_data~{$(mag_flag):1b}] run function djzc191:game/lib_magazine_check_inv_slot {slot:"inventory.8",inv_idx:17,cap:$(mag_size)}
$execute if items entity @s inventory.9 *[minecraft:custom_data~{$(mag_flag):1b}] run function djzc191:game/lib_magazine_check_inv_slot {slot:"inventory.9",inv_idx:18,cap:$(mag_size)}
$execute if items entity @s inventory.10 *[minecraft:custom_data~{$(mag_flag):1b}] run function djzc191:game/lib_magazine_check_inv_slot {slot:"inventory.10",inv_idx:19,cap:$(mag_size)}
$execute if items entity @s inventory.11 *[minecraft:custom_data~{$(mag_flag):1b}] run function djzc191:game/lib_magazine_check_inv_slot {slot:"inventory.11",inv_idx:20,cap:$(mag_size)}
$execute if items entity @s inventory.12 *[minecraft:custom_data~{$(mag_flag):1b}] run function djzc191:game/lib_magazine_check_inv_slot {slot:"inventory.12",inv_idx:21,cap:$(mag_size)}
$execute if items entity @s inventory.13 *[minecraft:custom_data~{$(mag_flag):1b}] run function djzc191:game/lib_magazine_check_inv_slot {slot:"inventory.13",inv_idx:22,cap:$(mag_size)}
$execute if items entity @s inventory.14 *[minecraft:custom_data~{$(mag_flag):1b}] run function djzc191:game/lib_magazine_check_inv_slot {slot:"inventory.14",inv_idx:23,cap:$(mag_size)}
$execute if items entity @s inventory.15 *[minecraft:custom_data~{$(mag_flag):1b}] run function djzc191:game/lib_magazine_check_inv_slot {slot:"inventory.15",inv_idx:24,cap:$(mag_size)}
$execute if items entity @s inventory.16 *[minecraft:custom_data~{$(mag_flag):1b}] run function djzc191:game/lib_magazine_check_inv_slot {slot:"inventory.16",inv_idx:25,cap:$(mag_size)}
$execute if items entity @s inventory.17 *[minecraft:custom_data~{$(mag_flag):1b}] run function djzc191:game/lib_magazine_check_inv_slot {slot:"inventory.17",inv_idx:26,cap:$(mag_size)}
$execute if items entity @s inventory.18 *[minecraft:custom_data~{$(mag_flag):1b}] run function djzc191:game/lib_magazine_check_inv_slot {slot:"inventory.18",inv_idx:27,cap:$(mag_size)}
$execute if items entity @s inventory.19 *[minecraft:custom_data~{$(mag_flag):1b}] run function djzc191:game/lib_magazine_check_inv_slot {slot:"inventory.19",inv_idx:28,cap:$(mag_size)}
$execute if items entity @s inventory.20 *[minecraft:custom_data~{$(mag_flag):1b}] run function djzc191:game/lib_magazine_check_inv_slot {slot:"inventory.20",inv_idx:29,cap:$(mag_size)}
$execute if items entity @s inventory.21 *[minecraft:custom_data~{$(mag_flag):1b}] run function djzc191:game/lib_magazine_check_inv_slot {slot:"inventory.21",inv_idx:30,cap:$(mag_size)}
$execute if items entity @s inventory.22 *[minecraft:custom_data~{$(mag_flag):1b}] run function djzc191:game/lib_magazine_check_inv_slot {slot:"inventory.22",inv_idx:31,cap:$(mag_size)}
$execute if items entity @s inventory.23 *[minecraft:custom_data~{$(mag_flag):1b}] run function djzc191:game/lib_magazine_check_inv_slot {slot:"inventory.23",inv_idx:32,cap:$(mag_size)}
$execute if items entity @s inventory.24 *[minecraft:custom_data~{$(mag_flag):1b}] run function djzc191:game/lib_magazine_check_inv_slot {slot:"inventory.24",inv_idx:33,cap:$(mag_size)}
$execute if items entity @s inventory.25 *[minecraft:custom_data~{$(mag_flag):1b}] run function djzc191:game/lib_magazine_check_inv_slot {slot:"inventory.25",inv_idx:34,cap:$(mag_size)}
$execute if items entity @s inventory.26 *[minecraft:custom_data~{$(mag_flag):1b}] run function djzc191:game/lib_magazine_check_inv_slot {slot:"inventory.26",inv_idx:35,cap:$(mag_size)}
