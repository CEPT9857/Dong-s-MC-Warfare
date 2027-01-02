scoreboard players remove 刻 djzc.time 1
execute if score 刻 djzc.time <= #0 djzc.time run scoreboard players remove 秒 djzc.time 1
execute if score 刻 djzc.time <= #0 djzc.time run scoreboard players set 刻 djzc.time 20
#刻<=0时减一秒，刻重置20
execute if score 秒 djzc.time <= #0 djzc.time run scoreboard players remove 分 djzc.time 1
execute if score 秒 djzc.time <= #0 djzc.time run scoreboard players set 秒 djzc.time 60
#秒<=0时减一分，秒重置60
execute if score 分 djzc.time < #0 djzc.time run function djzc444:game/end_ct
#分钟小于0，判定T战败
