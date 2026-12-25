# 读取待消耗 5.8mm 弹匣真实余弹（30 - damage），扣除 6 件组件并发放成品 QBZ-191
scoreboard players set #mag_dmg djzc191.tmp 0
execute store result score #mag_dmg djzc191.tmp run data get entity @s Inventory[{components:{"minecraft:item_model":"djzc191:qbz191_mag"}}].components."minecraft:damage"
scoreboard players set @s djzc191.ammo 30
scoreboard players operation @s djzc191.ammo -= #mag_dmg djzc191.tmp
execute if score @s djzc191.ammo matches ..-1 run scoreboard players set @s djzc191.ammo 0
execute if score @s djzc191.ammo matches 31.. run scoreboard players set @s djzc191.ammo 30

clear @s *[minecraft:item_model="djzc191:part_191_barrel"] 1
clear @s *[minecraft:item_model="djzc191:part_191_handguard"] 1
clear @s *[minecraft:item_model="djzc191:part_191_upper"] 1
clear @s *[minecraft:item_model="djzc191:part_191_lower"] 1
clear @s *[minecraft:item_model="djzc191:part_191_bolt"] 1
clear @s *[minecraft:item_model="djzc191:part_191_stock"] 1
clear @s *[minecraft:item_model="djzc191:qbz191_mag"] 1
give @s minecraft:stick[minecraft:item_model="djzc191:qbz191",minecraft:max_stack_size=1,minecraft:custom_model_data={strings:["idle","normal","safe"],flags:[false,false,false,false]},minecraft:custom_data={djzc191_gun:1b,scope:0b,grip:0b,suppressor:0b,bayonet:0b,gas:0b,firemode:0b,zero:0b,ctrl_mode:1b,no_mag:0b},minecraft:custom_name={"translate":"item.djzc191.qbz191","fallback":"QBZ-191","color":"white","bold":true,"italic":false},minecraft:lore=[{"translate":"lore.djzc191.qbz191.controls","fallback":"%1$s 连射 · %2$s 开镜 · %3$s+%4$s 换弹","color":"gray","italic":false,"with":[{"keybind":"key.use","color":"white"},{"keybind":"key.attack","color":"white"},{"keybind":"key.left","color":"white"},{"keybind":"key.right","color":"white"}]}],minecraft:piercing_weapon={deals_knockback:false,dismounts:false},minecraft:attack_range={min_reach:0.0,max_reach:0.0,min_creative_reach:0.0,max_creative_reach:0.0,hitbox_margin:0.0},minecraft:minimum_attack_charge=0.0,minecraft:swing_animation={type:"none",duration:1},minecraft:attribute_modifiers=[{type:"minecraft:attack_damage",amount:-1.0,id:"djzc191:no_vanilla_melee",operation:"add_value",slot:"mainhand"}],minecraft:enchantments={"djzc191:left_click_action":1,"djzc191:recoil_impulse":1},minecraft:enchantment_glint_override=false,minecraft:consumable={consume_seconds:999999.0,animation:"toot_horn",has_consume_particles:false},minecraft:use_effects={can_sprint:true,speed_multiplier:1.0,interact_vibrations:false},minecraft:tooltip_display={hidden_components:["minecraft:enchantments","minecraft:attribute_modifiers","minecraft:unbreakable"]},minecraft:unbreakable={}] 1
playsound djzc191:assembly.success player @s ~ ~ ~ 0.9 1.05
title @s actionbar {"translate":"djzc191.msg.assembly.done_191","fallback":"QBZ-191装配完成！","color":"green","bold":true}
advancement grant @s only djzc191:craft_qbz191
advancement grant @s only djzc191:craft_arsenal
