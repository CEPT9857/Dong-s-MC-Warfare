# 满级武器商（level 5）随机抽选整枪货架（25% 仅卖 191 | 15% 仅卖 201 | 8% 双枪齐售 | 52% 不卖枪）
# 整枪货架模板：先写入 storage djzc191:merchant，再按随机结果追加到村民 Offers.Recipes
data modify storage djzc191:merchant offer_191 set value {}
data modify storage djzc191:merchant offer_191.buy set value {id:"minecraft:emerald",count:48}
data modify storage djzc191:merchant offer_191.buyB set value {id:"minecraft:iron_block",count:4}
data modify storage djzc191:merchant offer_191.sell set value {}
data modify storage djzc191:merchant offer_191.sell.id set value "minecraft:stick"
data modify storage djzc191:merchant offer_191.sell.count set value 1
data modify storage djzc191:merchant offer_191.sell.components set value {}
data modify storage djzc191:merchant offer_191.sell.components."minecraft:item_model" set value "djzc191:qbz191"
data modify storage djzc191:merchant offer_191.sell.components."minecraft:max_stack_size" set value 1
data modify storage djzc191:merchant offer_191.sell.components."minecraft:custom_model_data" set value {strings:["idle","normal","safe"],flags:[false,false,false,false,false,true]}
data modify storage djzc191:merchant offer_191.sell.components."minecraft:custom_data" set value {djzc191_gun:1b,scope:0b,grip:0b,suppressor:0b,bayonet:0b,gas:0b,firemode:0b,zero:0b,ctrl_mode:1b,no_mag:0b,chambered:0b}
data modify storage djzc191:merchant offer_191.sell.components."minecraft:custom_name" set value {"translate":"item.djzc191.qbz191","fallback":"QBZ-191","color":"white","bold":true,"italic":false}
data modify storage djzc191:merchant offer_191.sell.components."minecraft:lore" set value [["",{"keybind":"key.use","color":"white","italic":false},{"translate":"djzc191.lore.seg.auto","fallback":" 连射 · ","color":"gray","italic":false},{"keybind":"key.attack","color":"white","italic":false},{"translate":"djzc191.lore.seg.ads","fallback":" 开镜 · ","color":"gray","italic":false},["",{"keybind":"key.left","color":"white","italic":false},{"text":"+","color":"dark_gray","italic":false},{"keybind":"key.right","color":"white","italic":false}],{"translate":"djzc191.lore.seg.reload","fallback":" 换弹","color":"gray","italic":false}],["",["",{"keybind":"key.sneak","color":"white","italic":false},{"text":"+","color":"dark_gray","italic":false},{"keybind":"key.left","color":"white","italic":false},{"text":"+","color":"dark_gray","italic":false},{"keybind":"key.right","color":"white","italic":false}],{"translate":"djzc191.lore.seg.gunsmith","fallback":" 改枪 · ","color":"dark_gray","italic":false},["",{"keybind":"key.sneak","color":"white","italic":false},{"text":"+","color":"dark_gray","italic":false},{"keybind":"key.forward","color":"white","italic":false},{"text":"+","color":"dark_gray","italic":false},{"keybind":"key.left","color":"white","italic":false},{"text":"+","color":"dark_gray","italic":false},{"keybind":"key.right","color":"white","italic":false}],{"translate":"djzc191.lore.seg.inspect","fallback":" 检视 · ","color":"dark_gray","italic":false},["",{"keybind":"key.sneak","color":"white","italic":false},{"text":"+","color":"dark_gray","italic":false},{"keybind":"key.back","color":"white","italic":false},{"text":"+","color":"dark_gray","italic":false},{"keybind":"key.left","color":"white","italic":false},{"text":"+","color":"dark_gray","italic":false},{"keybind":"key.right","color":"white","italic":false}],{"translate":"djzc191.lore.seg.firemode","fallback":" 快慢机","color":"dark_gray","italic":false}]]
data modify storage djzc191:merchant offer_191.sell.components."minecraft:piercing_weapon" set value {deals_knockback:false,dismounts:false}
data modify storage djzc191:merchant offer_191.sell.components."minecraft:attack_range" set value {min_reach:0.0,max_reach:0.0,min_creative_reach:0.0,max_creative_reach:0.0,hitbox_margin:0.0}
data modify storage djzc191:merchant offer_191.sell.components."minecraft:minimum_attack_charge" set value 0.0
data modify storage djzc191:merchant offer_191.sell.components."minecraft:swing_animation" set value {type:"none",duration:1}
data modify storage djzc191:merchant offer_191.sell.components."minecraft:attribute_modifiers" set value [{type:"minecraft:attack_damage",amount:-1.0,id:"djzc191:no_vanilla_melee",operation:"add_value",slot:"mainhand"}]
data modify storage djzc191:merchant offer_191.sell.components."minecraft:enchantments" set value {"djzc191:left_click_action":1,"djzc191:recoil_impulse":1}
data modify storage djzc191:merchant offer_191.sell.components."minecraft:enchantment_glint_override" set value false
data modify storage djzc191:merchant offer_191.sell.components."minecraft:consumable" set value {consume_seconds:999999.0,animation:"toot_horn",has_consume_particles:false}
data modify storage djzc191:merchant offer_191.sell.components."minecraft:use_effects" set value {can_sprint:true,speed_multiplier:1.0,interact_vibrations:false}
data modify storage djzc191:merchant offer_191.sell.components."minecraft:tooltip_display" set value {hidden_components:["minecraft:enchantments","minecraft:attribute_modifiers","minecraft:unbreakable"]}
data modify storage djzc191:merchant offer_191.sell.components."minecraft:unbreakable" set value {}
data modify storage djzc191:merchant offer_191.maxUses set value 4
data modify storage djzc191:merchant offer_191.xp set value 30
data modify storage djzc191:merchant offer_191.priceMultiplier set value 0.2f
data modify storage djzc191:merchant offer_191.rewardExp set value 1b
data modify storage djzc191:merchant offer_201 set value {}
data modify storage djzc191:merchant offer_201.buy set value {id:"minecraft:emerald",count:64}
data modify storage djzc191:merchant offer_201.buyB set value {id:"minecraft:netherite_ingot",count:2}
data modify storage djzc191:merchant offer_201.sell set value {}
data modify storage djzc191:merchant offer_201.sell.id set value "minecraft:spyglass"
data modify storage djzc191:merchant offer_201.sell.count set value 1
data modify storage djzc191:merchant offer_201.sell.components set value {}
data modify storage djzc191:merchant offer_201.sell.components."minecraft:item_model" set value "djzc191:qbu201"
data modify storage djzc191:merchant offer_201.sell.components."minecraft:max_stack_size" set value 1
data modify storage djzc191:merchant offer_201.sell.components."minecraft:custom_model_data" set value {flags:[true,false,false,false,false,false,false,true],strings:["idle"]}
data modify storage djzc191:merchant offer_201.sell.components."minecraft:custom_data" set value {djzc191_qbu201:1b,zero:1b,zero_m:300,scope:1b,no_mag:0b,safety:1b,stock_fold:0b,bipod:0b,chambered:0b}
data modify storage djzc191:merchant offer_201.sell.components."minecraft:use_effects" set value {can_sprint:true,speed_multiplier:0.2,interact_vibrations:false}
data modify storage djzc191:merchant offer_201.sell.components."minecraft:custom_name" set value {"translate":"item.djzc191.qbu201","fallback":"QBU-201","color":"white","bold":true,"italic":false}
data modify storage djzc191:merchant offer_201.sell.components."minecraft:lore" set value [["",{"keybind":"key.use","color":"white","italic":false},{"translate":"djzc191.lore.seg.ads_optic","fallback":" 开镜 · 镜内 ","color":"gray","italic":false},{"keybind":"key.sprint","color":"white","italic":false},{"translate":"djzc191.lore.seg.hip","fallback":" / 腰射 ","color":"gray","italic":false},{"keybind":"key.attack","color":"white","italic":false},{"translate":"djzc191.lore.seg.fire_q201","fallback":" 击发","color":"gray","italic":false}],["",["",{"keybind":"key.left","color":"white","italic":false},{"text":"+","color":"dark_gray","italic":false},{"keybind":"key.right","color":"white","italic":false}],{"translate":"djzc191.lore.seg.reload_dot","fallback":" 换弹 · ","color":"dark_gray","italic":false},["",{"keybind":"key.sneak","color":"white","italic":false},{"text":"+","color":"dark_gray","italic":false},{"keybind":"key.forward","color":"white","italic":false},{"text":"+","color":"dark_gray","italic":false},{"keybind":"key.left","color":"white","italic":false},{"text":"+","color":"dark_gray","italic":false},{"keybind":"key.right","color":"white","italic":false}],{"translate":"djzc191.lore.seg.inspect","fallback":" 检视 · ","color":"dark_gray","italic":false},["",{"keybind":"key.sneak","color":"white","italic":false},{"text":"+","color":"dark_gray","italic":false},{"keybind":"key.left","color":"white","italic":false},{"text":"+","color":"dark_gray","italic":false},{"keybind":"key.right","color":"white","italic":false}],{"translate":"djzc191.lore.seg.gunsmith_end","fallback":" 改枪","color":"dark_gray","italic":false},["",{"keybind":"key.sneak","color":"white","italic":false},{"text":"+","color":"dark_gray","italic":false},{"keybind":"key.back","color":"white","italic":false},{"text":"+","color":"dark_gray","italic":false},{"keybind":"key.left","color":"white","italic":false},{"text":"+","color":"dark_gray","italic":false},{"keybind":"key.right","color":"white","italic":false}],{"translate":"djzc191.lore.seg.sep_firemode","fallback":" · 快慢机","color":"dark_gray","italic":false}]]
data modify storage djzc191:merchant offer_201.sell.components."minecraft:piercing_weapon" set value {deals_knockback:false,dismounts:false}
data modify storage djzc191:merchant offer_201.sell.components."minecraft:attack_range" set value {min_reach:0.0,max_reach:0.0,min_creative_reach:0.0,max_creative_reach:0.0,hitbox_margin:0.0}
data modify storage djzc191:merchant offer_201.sell.components."minecraft:minimum_attack_charge" set value 0.0
data modify storage djzc191:merchant offer_201.sell.components."minecraft:swing_animation" set value {type:"none",duration:1}
data modify storage djzc191:merchant offer_201.sell.components."minecraft:attribute_modifiers" set value [{type:"minecraft:attack_damage",amount:-1.0,id:"djzc191:no_vanilla_melee_201",operation:"add_value",slot:"mainhand"},{type:"minecraft:movement_speed",amount:-0.08,id:"djzc191:qbu201_weight",operation:"add_multiplied_base",slot:"hand"}]
data modify storage djzc191:merchant offer_201.sell.components."minecraft:enchantments" set value {"djzc191:left_click_action":1,"djzc191:recoil_impulse":1}
data modify storage djzc191:merchant offer_201.sell.components."minecraft:enchantment_glint_override" set value false
data modify storage djzc191:merchant offer_201.sell.components."minecraft:tooltip_display" set value {hidden_components:["minecraft:enchantments","minecraft:unbreakable"]}
data modify storage djzc191:merchant offer_201.sell.components."minecraft:unbreakable" set value {}
data modify storage djzc191:merchant offer_201.maxUses set value 2
data modify storage djzc191:merchant offer_201.xp set value 40
data modify storage djzc191:merchant offer_201.priceMultiplier set value 0.2f
data modify storage djzc191:merchant offer_201.rewardExp set value 1b
execute store result score #vt_rng djzc191.tmp run random value 1..100
execute if score #vt_rng djzc191.tmp matches 1..25 run data modify entity @s Offers.Recipes append from storage djzc191:merchant offer_191
execute if score #vt_rng djzc191.tmp matches 26..40 run data modify entity @s Offers.Recipes append from storage djzc191:merchant offer_201
execute if score #vt_rng djzc191.tmp matches 41..48 run data modify entity @s Offers.Recipes append from storage djzc191:merchant offer_191
execute if score #vt_rng djzc191.tmp matches 41..48 run data modify entity @s Offers.Recipes append from storage djzc191:merchant offer_201
tag @s add djzc191.ws_master_init
