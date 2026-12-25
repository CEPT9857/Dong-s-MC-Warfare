# 盔甲商防弹胸甲随机抽选（28% 防弹 III 铁甲 | 17% 防弹 V 钻甲 | 55% 保持原版）
execute store result score #vt_rng djzc191.tmp run random value 1..100
execute if score #vt_rng djzc191.tmp matches 1..28 run data modify entity @s Offers.Recipes append value {buy:{id:"minecraft:emerald",count:22},sell:{id:"minecraft:iron_chestplate",count:1,components:{"minecraft:enchantments":{"djzc191:ballistic_protection":3}}},maxUses:8,xp:15,priceMultiplier:0.2f,rewardExp:1b}
execute if score #vt_rng djzc191.tmp matches 29..45 run data modify entity @s Offers.Recipes append value {buy:{id:"minecraft:emerald",count:44},sell:{id:"minecraft:diamond_chestplate",count:1,components:{"minecraft:enchantments":{"djzc191:ballistic_protection":5}}},maxUses:6,xp:25,priceMultiplier:0.2f,rewardExp:1b}
tag @s add djzc191.armorer_bp_init
