# 穿戴防弹魔咒装备解锁对应等级成就：由djzc191:tick每20tick对在线玩家调用一次，逐槽位读取防弹保护附魔等级并解锁对应等级成就（与合成附魔书触发的recipe_crafted并存）
scoreboard players set #adv_lv djzc191.tmp 0
execute store result score #adv_lv djzc191.tmp run data get entity @s equipment.head.components."minecraft:enchantments"."djzc191:ballistic_protection" 1
execute if score #adv_lv djzc191.tmp matches 1 run advancement grant @s only djzc191:craft_ballistic_1
execute if score #adv_lv djzc191.tmp matches 2 run advancement grant @s only djzc191:craft_ballistic_2
execute if score #adv_lv djzc191.tmp matches 3 run advancement grant @s only djzc191:craft_ballistic_3
execute if score #adv_lv djzc191.tmp matches 4 run advancement grant @s only djzc191:craft_ballistic_4
execute if score #adv_lv djzc191.tmp matches 5 run advancement grant @s only djzc191:craft_ballistic_5
execute if score #adv_lv djzc191.tmp matches 6 run advancement grant @s only djzc191:craft_ballistic_6
execute if score #adv_lv djzc191.tmp matches 7 run advancement grant @s only djzc191:craft_ballistic_7
scoreboard players set #adv_lv djzc191.tmp 0
execute store result score #adv_lv djzc191.tmp run data get entity @s equipment.chest.components."minecraft:enchantments"."djzc191:ballistic_protection" 1
execute if score #adv_lv djzc191.tmp matches 1 run advancement grant @s only djzc191:craft_ballistic_1
execute if score #adv_lv djzc191.tmp matches 2 run advancement grant @s only djzc191:craft_ballistic_2
execute if score #adv_lv djzc191.tmp matches 3 run advancement grant @s only djzc191:craft_ballistic_3
execute if score #adv_lv djzc191.tmp matches 4 run advancement grant @s only djzc191:craft_ballistic_4
execute if score #adv_lv djzc191.tmp matches 5 run advancement grant @s only djzc191:craft_ballistic_5
execute if score #adv_lv djzc191.tmp matches 6 run advancement grant @s only djzc191:craft_ballistic_6
execute if score #adv_lv djzc191.tmp matches 7 run advancement grant @s only djzc191:craft_ballistic_7
scoreboard players set #adv_lv djzc191.tmp 0
execute store result score #adv_lv djzc191.tmp run data get entity @s equipment.legs.components."minecraft:enchantments"."djzc191:ballistic_protection" 1
execute if score #adv_lv djzc191.tmp matches 1 run advancement grant @s only djzc191:craft_ballistic_1
execute if score #adv_lv djzc191.tmp matches 2 run advancement grant @s only djzc191:craft_ballistic_2
execute if score #adv_lv djzc191.tmp matches 3 run advancement grant @s only djzc191:craft_ballistic_3
execute if score #adv_lv djzc191.tmp matches 4 run advancement grant @s only djzc191:craft_ballistic_4
execute if score #adv_lv djzc191.tmp matches 5 run advancement grant @s only djzc191:craft_ballistic_5
execute if score #adv_lv djzc191.tmp matches 6 run advancement grant @s only djzc191:craft_ballistic_6
execute if score #adv_lv djzc191.tmp matches 7 run advancement grant @s only djzc191:craft_ballistic_7
scoreboard players set #adv_lv djzc191.tmp 0
execute store result score #adv_lv djzc191.tmp run data get entity @s equipment.feet.components."minecraft:enchantments"."djzc191:ballistic_protection" 1
execute if score #adv_lv djzc191.tmp matches 1 run advancement grant @s only djzc191:craft_ballistic_1
execute if score #adv_lv djzc191.tmp matches 2 run advancement grant @s only djzc191:craft_ballistic_2
execute if score #adv_lv djzc191.tmp matches 3 run advancement grant @s only djzc191:craft_ballistic_3
execute if score #adv_lv djzc191.tmp matches 4 run advancement grant @s only djzc191:craft_ballistic_4
execute if score #adv_lv djzc191.tmp matches 5 run advancement grant @s only djzc191:craft_ballistic_5
execute if score #adv_lv djzc191.tmp matches 6 run advancement grant @s only djzc191:craft_ballistic_6
execute if score #adv_lv djzc191.tmp matches 7 run advancement grant @s only djzc191:craft_ballistic_7
