# 冈格尼尔·贯穿（post_attack）：@s 为被命中的实体，执行位置即其位置
# 用 on attacker 取造成本次伤害的实体：投掷三叉戟命中时为投掷者，近战/突刺命中时为攻击者
# with entity @s 把攻击者 NBT 作为宏参数传入，供伤害函数还原击杀者
execute on attacker run function djzc444:game/lib_trident_ggne_impact_team with entity @s