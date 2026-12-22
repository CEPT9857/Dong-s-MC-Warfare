#修改游戏流程计算器
scoreboard players set game djzc.gameflow 0
scoreboard players reset @a djzc.score_ord
scoreboard players reset @a djzc.score_ord_time
advancement revoke @a only djzc444:score/high_threat
#清除分数制待结算指令与高威胁标记
#善后工作
effect clear @e[type=minecraft:armor_stand]
bossbar set djzc_game:time visible false
scoreboard players add @a[team=T] djzc.fight 1
scoreboard players add @a[team=CT] djzc.fight 1
scoreboard players set @a djzc.prepare 0

function djzc444:game/game_starter_nodisplay with storage djzc:map c1
function djzc444:game/game_starter_nodisplay with storage djzc:map c2
function djzc444:game/game_starter_nodisplay with storage djzc:map c3
function djzc444:game/game_starter_nodisplay with storage djzc:map d1
function djzc444:game/game_starter_nodisplay with storage djzc:map d2
function djzc444:game/game_starter_nodisplay with storage djzc:map d3
#重置启动器盔甲架状态，防止BUG

bossbar set djzc_point:a visible false
bossbar set djzc_point:b visible false
bossbar set djzc_point:c visible false
bossbar set djzc_point:d visible false
bossbar set djzc_game:time visible false
#关闭bossbar，防止BUG

#抹除工具类成就
advancement revoke @a from djzc444:tool/root

#默认重生点
execute as @a run spawnpoint @s -434 41 -709 -505 0
gamerule command_block_output true
#提示游戏结束
tellraw @a "——————"
tellraw @a [{translate:"djzc.msg.end",fallback:"游戏已结束！",color:"green"}]
tellraw @a [{translate:"djzc.msg.click_frame",fallback:"[ %1$s ]",with:[{translate:"djzc.msg.play_again",fallback:"点此再玩一局",color:"red",underlined:true}],hover_event:{action:"show_text",value:{translate:"djzc.msg.play_again.desc",fallback:"进入准备状态"}},click_event:{action:"run_command",command:"trigger djzc.prepare set 1"}}]

#将准备情况显示在玩家列表中
scoreboard objectives setdisplay list djzc.prepare
#把音乐按掉
schedule function djzc444:game/music_stop 10s replace
#运行一些其他该运行的函数
function #djzc999:on_game_end