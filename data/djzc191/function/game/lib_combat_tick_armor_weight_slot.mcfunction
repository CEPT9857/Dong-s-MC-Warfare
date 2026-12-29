scoreboard players set #wt_lv djzc191.tmp 0
$execute unless items entity @s armor.$(slot) *[minecraft:custom_data~{djzc191_wt_native:1b}] store result score #wt_lv djzc191.tmp run data get entity @s equipment.$(slot).components."minecraft:enchantments"."djzc191:ballistic_protection"
$execute unless items entity @s armor.$(slot) *[minecraft:custom_data~{djzc191_wt_native:1b}] if items entity @s armor.$(slot) minecraft:netherite_$(piece) if score #wt_lv djzc191.tmp matches ..3 run scoreboard players set #wt_lv djzc191.tmp 4
execute if score #wt_lv djzc191.tmp matches 8.. run scoreboard players set #wt_lv djzc191.tmp 7
scoreboard players operation #wt_add djzc191.tmp = #wt_lv djzc191.tmp
$scoreboard players set #wt_w djzc191.tmp $(weight)
scoreboard players operation #wt_add djzc191.tmp *= #wt_w djzc191.tmp
scoreboard players operation #wt djzc191.tmp += #wt_add djzc191.tmp
