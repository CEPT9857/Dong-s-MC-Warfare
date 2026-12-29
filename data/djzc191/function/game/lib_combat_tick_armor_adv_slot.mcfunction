scoreboard players set #adv_lv djzc191.tmp 0
$execute store result score #adv_lv djzc191.tmp run data get entity @s equipment.$(slot).components."minecraft:enchantments"."djzc191:ballistic_protection" 1
execute if score #adv_lv djzc191.tmp matches 1 run advancement grant @s only djzc191:craft_ballistic_1
execute if score #adv_lv djzc191.tmp matches 2 run advancement grant @s only djzc191:craft_ballistic_2
execute if score #adv_lv djzc191.tmp matches 3 run advancement grant @s only djzc191:craft_ballistic_3
execute if score #adv_lv djzc191.tmp matches 4 run advancement grant @s only djzc191:craft_ballistic_4
execute if score #adv_lv djzc191.tmp matches 5 run advancement grant @s only djzc191:craft_ballistic_5
execute if score #adv_lv djzc191.tmp matches 6 run advancement grant @s only djzc191:craft_ballistic_6
execute if score #adv_lv djzc191.tmp matches 7 run advancement grant @s only djzc191:craft_ballistic_7
