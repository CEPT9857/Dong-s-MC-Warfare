#Modified by CE_PT, 2026-12-19, ported from Polardivers-DLC (LGPL-2.1-or-later)
# 按假人的djzc.test_dummy_type分值套用兵种：0无兵种只清兵种tag，1-8对应八个兵种
execute if score @s djzc.test_dummy_type matches 1 run function djzc444:type/type_jzb
execute if score @s djzc.test_dummy_type matches 2 run function djzc444:type/type_jjs
execute if score @s djzc.test_dummy_type matches 3 run function djzc444:type/type_fkb
execute if score @s djzc.test_dummy_type matches 4 run function djzc444:type/type_ltjd
execute if score @s djzc.test_dummy_type matches 5 run function djzc444:type/type_scj
execute if score @s djzc.test_dummy_type matches 6 run function djzc444:type/type_yqb
execute if score @s djzc.test_dummy_type matches 7 run function djzc444:type/type_ggne
execute if score @s djzc.test_dummy_type matches 8 run function djzc444:type/type_bzb
execute if score @s djzc.test_dummy_type matches 0 run function djzc444:tag_clear