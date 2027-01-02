gamerule command_block_output false
gamerule mob_griefing false
schedule clear djzc444:game/music_stop
stopsound @a
function djzc444:game/time_initialize
function djzc888:map_swich

execute as @a[team=CT] run spawnpoint @s -405 30 -809
execute as @a[team=T] run spawnpoint @s -397 30 -809
#设定双方默认重生点为dz_djzc配装处，有经费做新地图的配装处以后，转移到unique

tp @a[team=CT] -405 30 -809
tp @a[team=T] -397 30 -809
#传送到dz_djzc配装处，有经费做新地图的配装处以后，转移到unique

bossbar set djzc_game:time visible true
bossbar set djzc_game:time value 900
function djzc444:game/time_display

scoreboard players reset @a djzc.CT
scoreboard players reset @a djzc.T
scoreboard players reset @a djzc.occupy
scoreboard players reset @a djzc.count_die
scoreboard players reset @a djzc.count_kill
scoreboard players reset @a djzc.gameflow
scoreboard players reset @a djzc.type
#重置必要的计分板

scoreboard players set @a djzc.score 0
scoreboard players reset @a djzc.score_ord
scoreboard players reset @a djzc.score_ord_time
scoreboard players reset @a djzc.score_resp
#重置本局分数与步话机指令状态

scoreboard players set #msg_id djzc.score_state 0
scoreboard players set #ciallo_time djzc.score_state 0
scoreboard players set #ciallo_team djzc.score_state 0
scoreboard players set CT.type djzc.score_state 0
scoreboard players set CT.time djzc.score_state 0
scoreboard players set CT.id djzc.score_state 0
scoreboard players set CT.uid djzc.score_state 0
scoreboard players set T.type djzc.score_state 0
scoreboard players set T.time djzc.score_state 0
scoreboard players set T.id djzc.score_state 0
scoreboard players set T.uid djzc.score_state 0
#重置分数制全局状态

gamemode adventure @a[team=T]
gamemode adventure @a[team=CT]

advancement grant @a only djzc444:fight/root

advancement revoke @a from djzc444:fight/count

function djzc444:points/x_point_reset with storage djzc:map a_point
function djzc444:points/x_point_reset with storage djzc:map b_point
function djzc444:points/x_point_reset with storage djzc:map c_point
function djzc444:points/x_point_reset with storage djzc:map d_point
#还原信标光柱为蓝色

scoreboard players set A djzc.gameflow 0
scoreboard players set B djzc.gameflow 0
scoreboard players set A+B djzc.gameflow 0
scoreboard players set B+ djzc.gameflow 0
scoreboard players set C djzc.gameflow 0
scoreboard players set C+ djzc.gameflow 0
scoreboard players set D djzc.gameflow 0
#还原四个点及启动器在游戏流程计算器的状态
scoreboard players set C1 djzc.gameflow 0
scoreboard players set C2 djzc.gameflow 0
scoreboard players set C3 djzc.gameflow 0
scoreboard players set C123 djzc.gameflow 0
scoreboard players set D1 djzc.gameflow 0
scoreboard players set D2 djzc.gameflow 0
scoreboard players set D3 djzc.gameflow 0
scoreboard players set D123 djzc.gameflow 0
#启动器在游戏流程计算器的状态
function djzc444:game/game_starter_reset with storage djzc:map c1
function djzc444:game/game_starter_reset with storage djzc:map c2
function djzc444:game/game_starter_reset with storage djzc:map c3
function djzc444:game/game_starter_reset with storage djzc:map d1
function djzc444:game/game_starter_reset with storage djzc:map d2
function djzc444:game/game_starter_reset with storage djzc:map d3
#重置启动器展示框

function djzc444:game/game_starter_nodisplay with storage djzc:map c1
function djzc444:game/game_starter_nodisplay with storage djzc:map c2
function djzc444:game/game_starter_nodisplay with storage djzc:map c3
function djzc444:game/game_starter_nodisplay with storage djzc:map d1
function djzc444:game/game_starter_nodisplay with storage djzc:map d2
function djzc444:game/game_starter_nodisplay with storage djzc:map d3
#重置启动器盔甲架状态

advancement revoke @a only djzc444:tool/hkb
#重置航空兵成就
advancement revoke @a only djzc444:score/high_threat
#清除高威胁标记

scoreboard objectives setdisplay list djzc.score
#将本局得分显示在玩家列表中

gamemode adventure @a[team=T]
gamemode adventure @a[team=CT]
#转为冒险模式

function #djzc999:on_game_start
#运行一些其他该运行的函数

function djzc444:game/flow_begin with storage djzc:map map_data
#冬战，启动！