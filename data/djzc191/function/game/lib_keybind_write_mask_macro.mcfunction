# 将逐键录入位图写入枪身 custom_data 指定键位字段（白名单：slot 仅 weapon.mainhand / weapon.offhand，val 仅 1..127）
execute unless data storage djzc191:kb_ui {slot:"weapon.mainhand"} unless data storage djzc191:kb_ui {slot:"weapon.offhand"} run return 0
scoreboard players set #guard_num djzc191.tmp -1
execute store result score #guard_num djzc191.tmp run data get storage djzc191:kb_ui val
execute unless score #guard_num djzc191.tmp matches 1..127 run return 0
$execute if data storage djzc191:kb_ui {field:"kbm_rel"} run item modify entity @s $(slot) {"function":"minecraft:set_custom_data","tag":"{kbm_rel:$(val)}"}
$execute if data storage djzc191:kb_ui {field:"kbm_ins"} run item modify entity @s $(slot) {"function":"minecraft:set_custom_data","tag":"{kbm_ins:$(val)}"}
$execute if data storage djzc191:kb_ui {field:"kbm_gs"} run item modify entity @s $(slot) {"function":"minecraft:set_custom_data","tag":"{kbm_gs:$(val)}"}
$execute if data storage djzc191:kb_ui {field:"kbm_ext"} run item modify entity @s $(slot) {"function":"minecraft:set_custom_data","tag":"{kbm_ext:$(val)}"}
$execute if data storage djzc191:kb_ui {field:"kbm_fm"} run item modify entity @s $(slot) {"function":"minecraft:set_custom_data","tag":"{kbm_fm:$(val)}"}
