# 满级盔甲商（level 5）35% 概率上架防弹 VI 下界合金胸甲
execute store result score #vt_rng djzc191.tmp run random value 1..100
execute if score #vt_rng djzc191.tmp matches 1..35 run data modify entity @s Offers.Recipes append value {buy:{id:"minecraft:emerald",count:64},buyB:{id:"minecraft:netherite_scrap",count:1},sell:{id:"minecraft:netherite_chestplate",count:1,components:{"minecraft:enchantments":{"djzc191:ballistic_protection":6}}},maxUses:4,xp:35,priceMultiplier:0.2f,rewardExp:1b}
tag @s add djzc191.armorer_master_init
