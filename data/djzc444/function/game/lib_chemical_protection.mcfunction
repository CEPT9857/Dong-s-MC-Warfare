#防化服去除debuff机制，先给玩家一个成就
advancement grant @s only djzc444:fight/armor_cbrn
#头部没有化学保护（含头槽为空、被换成别的头盔）：走“面具已离开头槽”分支
execute unless items entity @s armor.head *[enchantments~[{enchantments:"djzc444:chemical_protection",levels:{min:1}}]] run return run function djzc444:game/lib_chemical_protection_headless
#如果头部有防毒面具，清除吸入性/刺激性debuff
effect clear @s minecraft:nausea
effect clear @s minecraft:blindness
effect clear @s minecraft:darkness
effect clear @s minecraft:mining_fatigue
#防毒面具（呼吸道+眼防护）一定能防的四类：刺激性气体、催泪剂、烟幕烟尘、吸入性毒物

#化学防护模型 + 全身判定：胸/腿/脚任一缺失 → 切回单独面具并结束（跳过全身清除，省去后续扫描）
execute unless items entity @s armor.chest *[enchantments~[{enchantments:"djzc444:chemical_protection",levels:{min:1}}]] run return run function djzc444:game/lib_chemical_protection_mask
execute unless items entity @s armor.legs *[enchantments~[{enchantments:"djzc444:chemical_protection",levels:{min:1}}]] run return run function djzc444:game/lib_chemical_protection_mask
execute unless items entity @s armor.feet *[enchantments~[{enchantments:"djzc444:chemical_protection",levels:{min:1}}]] run return run function djzc444:game/lib_chemical_protection_mask

#四件套齐全 → 切面具+头罩一体
function djzc444:game/lib_chemical_protection_full

#如果全身上下都是化学防护装备，则清除debuff
effect clear @s minecraft:poison
effect clear @s minecraft:wither
effect clear @s minecraft:hunger
effect clear @s minecraft:weakness
effect clear @s minecraft:slowness
effect clear @s minecraft:instant_damage
effect clear @s minecraft:unluck
effect clear @s minecraft:bad_omen
effect clear @s minecraft:trial_omen
effect clear @s minecraft:raid_omen
effect clear @s minecraft:oozing
effect clear @s minecraft:weaving
effect clear @s minecraft:infested
effect clear @s minecraft:wind_charged
#不含 levitation（垂直机动机制）与 glowing（发光），避免破坏玩法
