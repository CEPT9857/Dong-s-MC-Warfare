#Modified by CE_PT, 2026-12-19, ported from Polardivers-DLC (LGPL-2.1-or-later)
# 给刚生成的假人套用兵种、复制选中假人的6槽位装备并收尾：清理临时标签、播放音效
execute as @e[type=mannequin,tag=djzc.test_dummy_new,limit=1] at @s run function djzc444:option/test_tool/dummy/type_apply
# 有选中假人时把其6槽位装备复制给新假人（选中假人作为生成模板）
execute if entity @e[type=mannequin,tag=djzc.test_dummy_sel] run item replace entity @e[type=mannequin,tag=djzc.test_dummy_new,limit=1] armor.head from entity @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] armor.head
execute if entity @e[type=mannequin,tag=djzc.test_dummy_sel] run item replace entity @e[type=mannequin,tag=djzc.test_dummy_new,limit=1] armor.chest from entity @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] armor.chest
execute if entity @e[type=mannequin,tag=djzc.test_dummy_sel] run item replace entity @e[type=mannequin,tag=djzc.test_dummy_new,limit=1] armor.legs from entity @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] armor.legs
execute if entity @e[type=mannequin,tag=djzc.test_dummy_sel] run item replace entity @e[type=mannequin,tag=djzc.test_dummy_new,limit=1] armor.feet from entity @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] armor.feet
execute if entity @e[type=mannequin,tag=djzc.test_dummy_sel] run item replace entity @e[type=mannequin,tag=djzc.test_dummy_new,limit=1] weapon.mainhand from entity @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] weapon.mainhand
execute if entity @e[type=mannequin,tag=djzc.test_dummy_sel] run item replace entity @e[type=mannequin,tag=djzc.test_dummy_new,limit=1] weapon.offhand from entity @e[type=mannequin,tag=djzc.test_dummy_sel,limit=1] weapon.offhand
# 复制装备后重置换色同步分数并按队伍重新染色，避免新假人沿用模板假人的旧配色
execute if entity @e[type=mannequin,tag=djzc.test_dummy_sel] run scoreboard players reset @e[type=mannequin,tag=djzc.test_dummy_new,limit=1] djzc444.armor_team
execute if entity @e[type=mannequin,tag=djzc.test_dummy_sel] run function djzc444:game/lib_armor_sync
execute as @e[type=mannequin,tag=djzc.test_dummy_new,limit=1] at @s run playsound minecraft:entity.armor_stand.place master @a[distance=..16] ~ ~ ~ 0.9 1.1
tag @e[tag=djzc.test_dummy_new] remove djzc.test_dummy_new