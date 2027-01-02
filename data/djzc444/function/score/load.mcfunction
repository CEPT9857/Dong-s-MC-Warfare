#分数制配置：得分表与窗口默认值（存在djzc.option虚拟玩家上，仅在缺省时写入，可在游戏内用/scoreboard调整）
execute unless score #kill djzc.option matches -2147483648..2147483647 run scoreboard players set #kill djzc.option 100
execute unless score #kill_ht djzc.option matches -2147483648..2147483647 run scoreboard players set #kill_ht djzc.option 300
execute unless score #occupy djzc.option matches -2147483648..2147483647 run scoreboard players set #occupy djzc.option 10
execute unless score #starter djzc.option matches -2147483648..2147483647 run scoreboard players set #starter djzc.option 150
execute unless score #spot djzc.option matches -2147483648..2147483647 run scoreboard players set #spot djzc.option 10
execute unless score #cover djzc.option matches -2147483648..2147483647 run scoreboard players set #cover djzc.option 5
execute unless score #respond djzc.option matches -2147483648..2147483647 run scoreboard players set #respond djzc.option 10
execute unless score #order djzc.option matches -2147483648..2147483647 run scoreboard players set #order djzc.option 15
execute unless score #point djzc.option matches -2147483648..2147483647 run scoreboard players set #point djzc.option 10
#0721得分法分界（Ciallo基础与敌方回复参数化模式共用）：1..7→+0（7%），8..79→+7（72%），80..100→+21（21%）
scoreboard players set #c_cut1 djzc.option 7
scoreboard players set #c_cut2 djzc.option 79
execute unless score #c_low djzc.option matches -2147483648..2147483647 run scoreboard players set #c_low djzc.option 0
execute unless score #c_mid djzc.option matches -2147483648..2147483647 run scoreboard players set #c_mid djzc.option 7
execute unless score #c_high djzc.option matches -2147483648..2147483647 run scoreboard players set #c_high djzc.option 21
execute unless score #c_hidden djzc.option matches -2147483648..2147483647 run scoreboard players set #c_hidden djzc.option 13
execute unless score #c_hidden_rate djzc.option matches -2147483648..2147483647 run scoreboard players set #c_hidden_rate djzc.option 13
#时间窗口（单位：tick）
execute unless score #win_respond djzc.option matches -2147483648..2147483647 run scoreboard players set #win_respond djzc.option 100
execute unless score #win_order djzc.option matches -2147483648..2147483647 run scoreboard players set #win_order djzc.option 600
execute unless score #win_ciallo djzc.option matches -2147483648..2147483647 run scoreboard players set #win_ciallo djzc.option 200
#航空兵解锁分数阈值缺省值（可由兵种管理或预设覆盖）
execute unless score 航空兵 djzc.type matches -2147483648..2147483647 run scoreboard players set 航空兵 djzc.type 500
#Ciallo敌方回复模式：0=参数化0721得分法（默认），1=100%+21
scoreboard players add ciallo_reply djzc.option 0
#宏参数：扫描半径、发光时长、阵营记录槽、提示文案与指令结算得分键
execute unless data storage djzc:score r_spot run data modify storage djzc:score r_spot set value 15
execute unless data storage djzc:score r_cover run data modify storage djzc:score r_cover set value 5
execute unless data storage djzc:score r_boom run data modify storage djzc:score r_boom set value 15
execute unless data storage djzc:score glow_sec run data modify storage djzc:score glow_sec set value 3
execute unless data storage djzc:score team run data modify storage djzc:score team set value {ct:{team:"CT"},t:{team:"T"}}
execute unless data storage djzc:score ab run data modify storage djzc:score ab set value {kill:{key:"kill",fallback:"消灭敌人+%1$s",color:"green"},kill_ht:{key:"kill_ht",fallback:"消灭高威胁目标+%1$s",color:"gold"},command:{key:"command",fallback:"合理指挥+%1$s",color:"aqua"}}
#占点动作栏按阵营细分（T进攻、CT防守），data merge 补键兼容旧存档
data merge storage djzc:score {ab:{occupy_ct:{a:{key:"occupy_ct_a",fallback:"防守A点+%1$s",color:"aqua"},b:{key:"occupy_ct_b",fallback:"防守B点+%1$s",color:"aqua"},c:{key:"occupy_ct_c",fallback:"防守C点+%1$s",color:"aqua"},d:{key:"occupy_ct_d",fallback:"防守D点+%1$s",color:"aqua"}}}}
data merge storage djzc:score {ab:{occupy_t:{a:{key:"occupy_t_a",fallback:"进攻A点+%1$s",color:"aqua"},b:{key:"occupy_t_b",fallback:"进攻B点+%1$s",color:"aqua"},c:{key:"occupy_t_c",fallback:"进攻C点+%1$s",color:"aqua"},d:{key:"occupy_t_d",fallback:"进攻D点+%1$s",color:"aqua"}}}}
#激活启动器动作栏参数，兼容旧存档
data merge storage djzc:score {ab:{starter:{c1:{key:"starter_c1",fallback:"激活启动器[C1]+%1$s",color:"aqua"},c2:{key:"starter_c2",fallback:"激活启动器[C2]+%1$s",color:"aqua"},c3:{key:"starter_c3",fallback:"激活启动器[C3]+%1$s",color:"aqua"},d1:{key:"starter_d1",fallback:"激活启动器[D1]+%1$s",color:"aqua"},d2:{key:"starter_d2",fallback:"激活启动器[D2]+%1$s",color:"aqua"},d3:{key:"starter_d3",fallback:"激活启动器[D3]+%1$s",color:"aqua"}}}}
execute unless data storage djzc:score order run data modify storage djzc:score order set value {hold:{gain:"#order"},point:{gain:"#point"}}
#全局状态缺省
scoreboard players add #clock djzc.score_state 0
scoreboard players add #msg_id djzc.score_state 0
scoreboard players add #uid djzc.score_state 0
scoreboard players add #ciallo_time djzc.score_state 0
scoreboard players add #ciallo_team djzc.score_state 0
scoreboard players add CT.type djzc.score_state 0
scoreboard players add CT.time djzc.score_state 0
scoreboard players add CT.id djzc.score_state 0
scoreboard players add CT.uid djzc.score_state 0
scoreboard players add T.type djzc.score_state 0
scoreboard players add T.time djzc.score_state 0
scoreboard players add T.id djzc.score_state 0
scoreboard players add T.uid djzc.score_state 0