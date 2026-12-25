# 图书管理员防弹附魔书随机抽选（40% 额外上架防弹 II 或 IV，叠加原生 #minecraft:tradeable 池）
execute store result score #vt_rng djzc191.tmp run random value 1..100
execute if score #vt_rng djzc191.tmp matches 1..24 run data modify entity @s Offers.Recipes append value {buy:{id:"minecraft:emerald",count:14},buyB:{id:"minecraft:book",count:1},sell:{id:"minecraft:enchanted_book",count:1,components:{"minecraft:stored_enchantments":{"djzc191:ballistic_protection":2}}},maxUses:12,xp:10,priceMultiplier:0.2f,rewardExp:1b}
execute if score #vt_rng djzc191.tmp matches 25..40 run data modify entity @s Offers.Recipes append value {buy:{id:"minecraft:emerald",count:24},buyB:{id:"minecraft:book",count:1},sell:{id:"minecraft:enchanted_book",count:1,components:{"minecraft:stored_enchantments":{"djzc191:ballistic_protection":4}}},maxUses:12,xp:15,priceMultiplier:0.2f,rewardExp:1b}
tag @s add djzc191.bp_trade_init
