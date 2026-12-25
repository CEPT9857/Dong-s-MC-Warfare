# 读取待消耗 12.7mm 弹匣真实余弹（5 - damage），扣除零件并发放成品 QBU-201
scoreboard players set #mag_dmg djzc191.tmp 0
execute store result score #mag_dmg djzc191.tmp run data get entity @s Inventory[{components:{"minecraft:item_model":"djzc191:qbu201_mag"}}].components."minecraft:damage"
scoreboard players set @s djzc191.q201_ammo 5
scoreboard players operation @s djzc191.q201_ammo -= #mag_dmg djzc191.tmp
execute if score @s djzc191.q201_ammo matches ..-1 run scoreboard players set @s djzc191.q201_ammo 0
execute if score @s djzc191.q201_ammo matches 6.. run scoreboard players set @s djzc191.q201_ammo 5

clear @s *[minecraft:item_model="djzc191:part_201_barrel"] 1
clear @s *[minecraft:item_model="djzc191:part_201_bolt"] 1
clear @s *[minecraft:item_model="djzc191:part_201_receiver"] 1
clear @s *[minecraft:item_model="djzc191:part_201_stock"] 1
clear @s *[minecraft:item_model="djzc191:qbu201_mag"] 1
clear @s minecraft:spyglass[!minecraft:custom_data] 1
give @s minecraft:spyglass[minecraft:item_model="djzc191:qbu201",minecraft:max_stack_size=1,minecraft:custom_model_data={flags:[true,false,false,false,false,false,false],strings:["idle"]},minecraft:custom_data={djzc191_qbu201:1b,zero:1b,zero_m:300,scope:1b,no_mag:0b,safety:1b,stock_fold:0b,bipod:0b},minecraft:use_effects={can_sprint:true,speed_multiplier:0.2,interact_vibrations:false},minecraft:custom_name={"translate":"item.djzc191.qbu201","fallback":"QBU-201","color":"white","bold":true,"italic":false},minecraft:lore=[{"translate":"lore.djzc191.qbu201.controls","fallback":"%1$s 开镜 · 镜内 %2$s / 腰射 %3$s 开火","color":"gray","italic":false,"with":[{"keybind":"key.use","color":"white"},{"keybind":"key.sprint","color":"gold"},{"keybind":"key.attack","color":"white"}]},{"translate":"lore.djzc191.qbu201.controls2","fallback":"%1$s+%2$s 换弹 · %3$s+%1$s+%4$s+%2$s 检视","color":"dark_gray","italic":false,"with":[{"keybind":"key.left","color":"gray"},{"keybind":"key.right","color":"gray"},{"keybind":"key.sneak","color":"gray"},{"keybind":"key.forward","color":"gray"}]}],minecraft:piercing_weapon={deals_knockback:false,dismounts:false},minecraft:attack_range={min_reach:0.0,max_reach:0.0,min_creative_reach:0.0,max_creative_reach:0.0,hitbox_margin:0.0},minecraft:minimum_attack_charge=0.0,minecraft:swing_animation={type:"none",duration:1},minecraft:attribute_modifiers=[{type:"minecraft:attack_damage",amount:-1.0,id:"djzc191:no_vanilla_melee_201",operation:"add_value",slot:"mainhand"},{type:"minecraft:movement_speed",amount:-0.08,id:"djzc191:qbu201_weight",operation:"add_multiplied_base",slot:"hand"}],minecraft:enchantments={"djzc191:left_click_action":1,"djzc191:recoil_impulse":1},minecraft:enchantment_glint_override=false,minecraft:tooltip_display={hidden_components:["minecraft:enchantments","minecraft:unbreakable"]},minecraft:unbreakable={}] 1
playsound djzc191:assembly.success player @s ~ ~ ~ 0.9 0.9
title @s actionbar {"translate":"djzc191.msg.assembly.done_201","fallback":"QBU-201装配完成！","color":"light_purple","bold":true}
advancement grant @s only djzc191:craft_qbu201
advancement grant @s only djzc191:craft_arsenal
