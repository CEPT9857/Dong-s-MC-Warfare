# QBU-201 拉栓动画结束落定（with storage djzc191:q201_hand）：开火键上膛（ch_ui=0）ch_act=1 时从弹匣取1发上膛并提示；枪匠台开关（ch_ui=1）点击时已生效只收尾；ch_act=0 击发后自动拉栓只退壳，保持未上膛需再手动上膛
execute unless score @s djzc191.ch_ui matches 1 unless entity @s[gamemode=creative] if score @s djzc191.ch_act matches 1 if score @s djzc191.q201_ammo matches 1.. run function djzc191:game/lib_qbu201_bolt_feed
execute unless score @s djzc191.ch_ui matches 1 if entity @s[gamemode=creative] if score @s djzc191.ch_act matches 1 run function djzc191:game/lib_qbu201_set_chambered_on with storage djzc191:q201_hand
# 开火键手动上膛（ch_act=1）成功上膛时给出完成提示；枪匠台上膛与击发后自动拉栓不提示
$execute unless score @s djzc191.ch_ui matches 1 if score @s djzc191.ch_act matches 1 if items entity @s $(slot) *[minecraft:custom_data~{chambered:1b}] run scoreboard players set @s djzc191.warn_cd 30
$execute unless score @s djzc191.ch_ui matches 1 if score @s djzc191.ch_act matches 1 if items entity @s $(slot) *[minecraft:custom_data~{chambered:1b}] run title @s actionbar {"translate":"djzc191.hud.chambered","fallback":"已上膛","color":"green","bold":true}
scoreboard players set @s djzc191.ch_act 0
scoreboard players set @s djzc191.ch_ui 0
