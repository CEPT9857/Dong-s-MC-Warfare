#由唯一时钟 djzc.time 换算剩余秒数（分×60+秒-1），供 BossBar 与对话框共用
scoreboard players set #disp_total djzc.time 0
execute if score 分 djzc.time matches 0.. run scoreboard players operation #disp_total djzc.time = 分 djzc.time
execute if score 分 djzc.time matches 0.. run scoreboard players operation #disp_total djzc.time *= #60 djzc.time
execute if score 分 djzc.time matches 0.. run scoreboard players operation #disp_total djzc.time += 秒 djzc.time
execute if score 分 djzc.time matches 0.. run scoreboard players remove #disp_total djzc.time 1
#进度条与归零隐藏
execute store result bossbar djzc_game:time value run scoreboard players get #disp_total djzc.time
execute if score #disp_total djzc.time matches 0 if score game djzc.gameflow matches 1 run bossbar set djzc_game:time visible false
#标准 0-59 分秒
scoreboard players operation #disp_min djzc.time = #disp_total djzc.time
scoreboard players operation #disp_min djzc.time /= #60 djzc.time
scoreboard players operation #disp_sec djzc.time = #disp_total djzc.time
scoreboard players operation #disp_sec djzc.time %= #60 djzc.time
#对话框存储
execute store result storage djzc:game minute int 1 run scoreboard players get #disp_min djzc.time
execute store result storage djzc:game second int 1 run scoreboard players get #disp_sec djzc.time
execute store result storage djzc:type_manage minute int 1 run scoreboard players get #disp_min djzc.time
execute store result storage djzc:type_manage second int 1 run scoreboard players get #disp_sec djzc.time
#刷新 BossBar 动态标题
function djzc444:game/time_bossbar_name with storage djzc:game
