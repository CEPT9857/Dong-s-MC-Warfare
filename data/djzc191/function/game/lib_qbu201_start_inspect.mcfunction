# 启动 QBU-201 68 帧艺术检视动画（含拉栓膛内验弹）
execute if score @s djzc191.q201_bolt matches 1.. run return 0
execute if score @s djzc191.q201_rel matches 1.. run return 0
execute if score @s djzc191.q201_ins matches 1.. run return 0
scoreboard players set @s djzc191.q201_ins 1
scoreboard players set @s djzc191.hud_cd 70
execute at @s run playsound djzc191:weapon.qbu201.inspect_turn player @s ~ ~ ~ 0.72 1.0
advancement grant @s only djzc191:gunsmith_nerd

scoreboard players add @s djzc191.ins_cnt 1
execute if score @s djzc191.ins_cnt matches 10.. run advancement grant @s only djzc191:mag_check_habit
