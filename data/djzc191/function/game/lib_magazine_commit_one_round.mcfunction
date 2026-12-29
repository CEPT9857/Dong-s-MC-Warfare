# 第 4 帧压入 1 发弹药（支持 5.8mm 30发弹匣与 12.7mm 5发弹匣）
scoreboard players remove #ml_dmg djzc191.tmp 1
execute if score #ml_dmg djzc191.tmp matches ..0 run scoreboard players set #ml_dmg djzc191.tmp 0
scoreboard players operation #ml_rem djzc191.tmp = #ml_max djzc191.tmp
scoreboard players operation #ml_rem djzc191.tmp -= #ml_dmg djzc191.tmp
execute store result storage djzc191:ml new_dmg int 1 run scoreboard players get #ml_dmg djzc191.tmp
execute store result storage djzc191:ml new_rem int 1 run scoreboard players get #ml_rem djzc191.tmp
function djzc191:game/lib_magazine_write_loaded_mag with storage djzc191:ml
$execute unless entity @s[gamemode=creative] run item modify entity @s $(ammunition_slot) djzc191:ammo_dec_one
execute at @s run playsound djzc191:weapon.mag.load_round player @s ~ ~ ~ 0.80 1.0
scoreboard players set @s djzc191.hud_cd 45
execute if score #ml_cal djzc191.tmp matches 1 run title @s actionbar ["",{"translate":"djzc191.hud.mag_loading","fallback":"5.8mm压弹","color":"gold","bold":true},{"text":"  ","color":"dark_gray"},{"score":{"name":"#ml_rem","objective":"djzc191.tmp"},"color":"yellow","bold":true},{"text":"/30","color":"gray"}]
execute if score #ml_cal djzc191.tmp matches 2 run title @s actionbar ["",{"translate":"djzc191.hud.mag_loading_127","fallback":"12.7mm压弹","color":"gold","bold":true},{"text":"  ","color":"dark_gray"},{"score":{"name":"#ml_rem","objective":"djzc191.tmp"},"color":"yellow","bold":true},{"text":"/5","color":"gray"}]

scoreboard players add @s djzc191.load_cnt 1
execute if score @s djzc191.load_cnt matches 30.. run advancement grant @s only djzc191:brass_patience
