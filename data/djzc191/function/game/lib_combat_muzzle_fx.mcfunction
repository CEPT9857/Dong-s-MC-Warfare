# 真实浅灰枪口硝烟（严格绑定左右手/开镜 3D 枪口坐标，绝不遮挡视线）
execute if score #is_supp djzc191.tmp matches 0 run particle minecraft:dust{color:[0.82,0.82,0.80],scale:0.35} ~ ~ ~ 0.02 0.02 0.02 0.01 1 force @a
execute if score #is_supp djzc191.tmp matches 1 run particle minecraft:dust{color:[0.75,0.75,0.75],scale:0.25} ~ ~ ~ 0.015 0.015 0.015 0.01 1 force @a
