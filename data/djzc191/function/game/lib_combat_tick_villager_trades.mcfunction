# 每 40 tick 扫描一次已生成交易列表的武器商、图书管理员与盔甲商，补充防弹魔咒、防弹盔甲与满级整枪货架
scoreboard players add #vt_cd djzc191.tmp 1
execute if score #vt_cd djzc191.tmp matches ..39 run return 0
scoreboard players set #vt_cd djzc191.tmp 0

# 武器商：防弹 III / V 附魔书
execute as @e[type=minecraft:villager,tag=!djzc191.bp_trade_init,nbt={VillagerData:{profession:"minecraft:weaponsmith"},Offers:{Recipes:[{}]}}] run function djzc191:game/lib_combat_add_weaponsmith_bp

# 满级武器商（level 5）：QBZ-191 与 QBU-201 整枪
execute as @e[type=minecraft:villager,tag=!djzc191.ws_master_init,nbt={VillagerData:{profession:"minecraft:weaponsmith",level:5},Offers:{Recipes:[{}]}}] run function djzc191:game/lib_combat_add_weaponsmith_guns

# 图书管理员：防弹 II / IV 附魔书（叠加原生 #minecraft:tradeable 随机池）
execute as @e[type=minecraft:villager,tag=!djzc191.bp_trade_init,nbt={VillagerData:{profession:"minecraft:librarian"},Offers:{Recipes:[{}]}}] run function djzc191:game/lib_combat_add_librarian_bp

# 盔甲商：防弹铁甲（防弹 III）与防弹钻甲（防弹 V）
execute as @e[type=minecraft:villager,tag=!djzc191.armorer_bp_init,nbt={VillagerData:{profession:"minecraft:armorer"},Offers:{Recipes:[{}]}}] run function djzc191:game/lib_combat_add_armorer_bp

# 满级盔甲商（level 5）：防弹下界合金甲（防弹 VI）
execute as @e[type=minecraft:villager,tag=!djzc191.armorer_master_init,nbt={VillagerData:{profession:"minecraft:armorer",level:5},Offers:{Recipes:[{}]}}] run function djzc191:game/lib_combat_add_armorer_master_bp
