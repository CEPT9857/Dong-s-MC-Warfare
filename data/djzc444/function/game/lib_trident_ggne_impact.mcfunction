# 冈格尼尔·贯穿：投掷出的三叉戟落地（命中方块）后，对落点周围1格内的敌方单位施加冈格尼尔伤害
# 执行位置为命中方块处。若执行者是三叉戟，用 on origin 取得投掷者；否则执行者本身就是持有着
# with entity @s 把投掷者 NBT 作为宏参数传入，供伤害函数还原击杀者
execute if entity @s[type=minecraft:trident] on origin run function djzc444:game/lib_trident_ggne_impact_team with entity @s
execute unless entity @s[type=minecraft:trident] run function djzc444:game/lib_trident_ggne_impact_team with entity @s