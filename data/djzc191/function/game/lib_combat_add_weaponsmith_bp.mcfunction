# 武器商防弹附魔书随机抽选（45% 上架防弹 III 或 V 之一，55% 保持原版）
execute store result score #vt_rng djzc191.tmp run random value 1..100
execute if score #vt_rng djzc191.tmp matches 1..28 run data modify entity @s Offers.Recipes append value {buy:{id:"minecraft:emerald",count:16},buyB:{id:"minecraft:book",count:1},sell:{id:"minecraft:enchanted_book",count:1,components:{"minecraft:stored_enchantments":{"djzc191:ballistic_protection":3}}},maxUses:12,xp:10,priceMultiplier:0.2f,rewardExp:1b}
execute if score #vt_rng djzc191.tmp matches 29..45 run data modify entity @s Offers.Recipes append value {buy:{id:"minecraft:emerald",count:28},buyB:{id:"minecraft:book",count:1},sell:{id:"minecraft:enchanted_book",count:1,components:{"minecraft:stored_enchantments":{"djzc191:ballistic_protection":5}}},maxUses:12,xp:20,priceMultiplier:0.2f,rewardExp:1b}
tag @s add djzc191.bp_trade_init
