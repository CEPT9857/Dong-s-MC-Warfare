# 方块命中反馈宏（贴合着弹点扬尘与火花，不再产生分离黑烟）
$particle minecraft:crit $(x) $(y) $(z) 0.06 0.06 0.06 0.06 4 force @a
$particle minecraft:dust{color:[0.78,0.76,0.72],scale:0.55} $(x) $(y) $(z) 0.08 0.08 0.08 0.01 4 force @a
$particle minecraft:electric_spark $(x) $(y) $(z) 0.06 0.06 0.06 0.04 3 force @a
$playsound djzc191:weapon.qbz191.hit_block block @a $(x) $(y) $(z) 0.85 1.0
