tellraw @a [{text:"[djzc444] ",color:"aqua"},{translate:"djzc.msg.load",fallback:"冬季战场v1.0.7.2加载成功！",color:green}]
tellraw @a [{text:"[djzc444] ",color:"aqua"},{translate:resourcepack.loaded.detect,fallback:"您目前未安装冬季战场相关资源包，可能会缺失部分游戏体验",color:"dark_aqua"}]
execute unless score boost djzc.option matches 1 run tellraw @a [{text:"[djzc444] ",color:"aqua"},{translate:"djzc.msg.load_unboost",fallback:"检测到您未处于boost模式，点击可启用boost",color:"red"},{translate:"djzc.msg.click_frame",fallback:"[ %1$s ]",with:[{translate:"djzc.dialog.op.boost",fallback:"启用Boost","color":"gold",underlined:true}],hover_event:{action:"show_text",value:{translate:"djzc.msg.load_unboost.desc",fallback:"启用后，将关闭怪物生成等游戏规则，这是我们推荐的游戏模式"}},click_event:{action:"run_command",command:"function djzc444:option/boost"}}]
execute if score boost djzc.option matches 1 run tellraw @a [{text:"[djzc444] ",color:"aqua"},{translate:"djzc.msg.load_boost",fallback:"检测到您已处于boost模式，点击可禁用boost",color:"green"},{translate:"djzc.msg.click_frame",fallback:"[ %1$s ]",with:[{translate:"djzc.dialog.op.unboost",fallback:"关闭Boost","color":"gold",underlined:true}],hover_event:{action:"show_text",value:{translate:"djzc.msg.load_boost.desc",fallback:"禁用后，游戏将启用怪物破坏地形等规则，建议您在此之前备份存档"}},click_event:{action:"run_command",command:"function djzc444:option/unboost"}}]

execute if score debug djzc.option matches 1 run tellraw @a [{text:"[djzc444] ",color:"aqua"},{translate:"djzc.msg.load_debug",fallback:"检测到您处于debug模式，点击可禁用debug",color:"green"},{translate:"djzc.msg.click_frame",fallback:"[ %1$s ]",with:[{translate:"djzc.dialog.op.undebug",fallback:"关闭debug","color":"gold",underlined:true}],hover_event:{action:"show_text",value:{translate:"djzc.msg.load_debug.desc",fallback:"禁用后，兵种选择和传送系统仅在玩家Y<40时可用"}},click_event:{action:"run_command",command:"scoreboard players set debug djzc.option 0"}}]
execute unless score harmony djzc.option matches 0 run tellraw @a [{text:"[djzc444] ",color:"aqua"},{translate:"djzc.msg.load_harmony",fallback:"健康游戏忠告:抵制不良游戏，拒绝盗版游戏。注意自我保护，谨防受骗上当。适度游戏益脑，沉迷游戏伤身。合理安排时间，享受健康生活。",color:"white"}]
#加载信息

gamerule keep_inventory true
gamerule players_sleeping_percentage 33

advancement grant @a only djzc444:fight/root
advancement grant @a from djzc444:intro/root
#初始成就

setworldspawn -434 41 -709 -505 0
execute as @a run spawnpoint @s -434 41 -709 -505 0
#默认重生点，jc_basic中的起始点，用两种方法设置，防止BUG

scoreboard objectives add djzc.gameflow dummy {translate:"djzc.scoreboard.gameflow",fallback:"游戏流程计算器"}
#游戏流程计算器

scoreboard objectives add djzc.time dummy {translate:"djzc.scoreboard.time",fallback:"剩余时间"}
scoreboard objectives add djzc.time2 dummy {translate:"djzc.scoreboard.time2",fallback:"常驻时钟"}
scoreboard objectives add djzc.point dummy
#占点状态（#数字常量与对局时钟共用 djzc.time）
scoreboard players set #0 djzc.time 0
scoreboard players set #15 djzc.time 15
scoreboard players set #60 djzc.time 60
scoreboard players set #1000 djzc.time 1000
scoreboard players set #1040 djzc.time 1040
#加载时即建好 #数字常量池，防止首次初始化时 second 早于 time_initialize 触发除零
scoreboard objectives add djzc.airport_ct dummy {translate:"djzc.scoreboard.airport_ct",fallback:"CT机场计时"}
scoreboard objectives add djzc.airport_t dummy {translate:"djzc.scoreboard.airport_t",fallback:"T机场计时"}
#机场计时

scoreboard objectives add djzc.stat_kill playerKillCount {translate:"djzc.scoreboard.stat_kill",fallback:"击杀数"}
scoreboard objectives add djzc.stat_death deathCount {translate:"djzc.scoreboard.stat_death",fallback:"阵亡数"}
scoreboard objectives add djzc.option trigger {translate:"djzc.scoreboard.option",fallback:"设置"}
scoreboard players add api djzc.option 0
scoreboard players add addon_init djzc.option 0
#扩展模式配置假名，已有存档重载时补建，避免缺分数
scoreboard objectives add djzc.hp health {translate:"djzc.scoreboard.hp",fallback:"cm"}
scoreboard objectives add djzc.type dummy {translate:"djzc.scoreboard.type",fallback:"兵种计算"}

scoreboard objectives add djzc.CT teamkill.dark_red {translate:"djzc.scoreboard.ct",fallback:"击杀数"}
scoreboard objectives add djzc.T teamkill.dark_aqua {translate:"djzc.scoreboard.t",fallback:"击杀数"}
scoreboard objectives add djzc.CT_D_by_T killedByTeam.dark_red
scoreboard objectives add djzc.T_D_by_CT killedByTeam.dark_aqua
scoreboard objectives add djzc.count_kill playerKillCount {translate:"djzc.scoreboard.djzc.count_kill",fallback:"本局击杀数"}
scoreboard objectives add djzc.count_die deathCount {translate:"djzc.scoreboard.djzc.count_die",fallback:"本局阵亡数"}
scoreboard objectives add djzc.count_die1 deathCount

scoreboard objectives add djzc.fight dummy {translate:"djzc.scoreboard.fight",fallback:"战斗场次"}
scoreboard objectives add djzc.fight_win dummy {translate:"djzc.scoreboard.fight_win",fallback:"胜利场次"}
scoreboard objectives add djzc.fight_lost dummy {translate:"djzc.scoreboard.fight_lost",fallback:"失败场次"}
scoreboard objectives add djzc.prepare trigger {translate:"djzc.scoreboard.prepare",fallback:"准备"}

scoreboard objectives add djzc.eula trigger
#用户协议

scoreboard objectives add djzc.join minecraft.custom:minecraft.leave_game
#上线检测，绑定 leave_game 统计项，玩家退出游戏时自动+1

scoreboard objectives add djzc.cbrn_model dummy
#化学防护头盔模型状态：0=未处理，1=单独面具，2=面具+头罩一体

scoreboard objectives add djzc.tp trigger
#传送系统
scoreboard objectives add djzc.type_choose trigger
#兵种选择

scoreboard objectives add djzc.ctmsg trigger
scoreboard objectives add djzc.tmsg trigger
#保证通讯畅通

scoreboard objectives add djzc.occupy dummy
#占点次数统计

scoreboard objectives add djzc.score dummy {translate:"djzc.scoreboard.djzc.score",fallback:"本局得分"}
scoreboard objectives add djzc.score_total dummy {translate:"djzc.scoreboard.djzc.score_total",fallback:"累计经验"}
scoreboard objectives add djzc.score_state dummy
scoreboard objectives add djzc.score_uid dummy
scoreboard objectives add djzc.score_resp dummy
scoreboard objectives add djzc.score_ord dummy
scoreboard objectives add djzc.score_ord_time dummy
#分数制计分板（得分表常量并入djzc.option虚拟玩家）

scoreboard objectives add djzc666.track dummy {translate:"djzc666.scoreboard.track",fallback:"导弹向量制导计算"}
#喷火器系统（djzc666 复杂逻辑武器，统一在 djzc444 初始化）
scoreboard objectives add djzc666.flame_calc dummy
scoreboard objectives add djzc666.flame_uid dummy
scoreboard players set #forty djzc666.flame_calc 40
scoreboard players set #uid djzc666.flame_uid 0
#清理可能残留的喷火状态
tag @e[tag=flame_hit] remove flame_hit
data remove storage djzc666:flame caster_team

scoreboard objectives add djzc.r_click2 minecraft.used:minecraft.egg "r_click_egg"
scoreboard objectives add djzc.r_click3 minecraft.used:minecraft.blue_egg "r_click_blue_egg"
scoreboard objectives add djzc.r_click4 minecraft.used:minecraft.brown_egg "r_click_brown_egg"
scoreboard objectives add djzc.r_click5 minecraft.used:minecraft.carrot_on_a_stick "r_click_boom_marker"
scoreboard objectives add djzc.r_click6 minecraft.used:minecraft.warped_fungus_on_a_stick "r_click_warped_fungus_on_a_stick"
scoreboard objectives add djzc.r_click7 minecraft.used:minecraft.written_book "r_click_written_book"
#行为检测类计分板

scoreboard objectives add djzc444.armor_team dummy
#护甲纹饰同步状态：1=CT，2=T，没分数=还没同步
scoreboard objectives add djzc444.armor_slot dummy
#护甲同步遍历槽位的临时计数
scoreboard objectives add djzc444.cbrn_slot dummy
#化学防护面具遍历槽位的临时计数

scoreboard objectives add djzc.map trigger
#注入地图参数

scoreboard players set 1 djzc.r_click7 1
#常量设置

scoreboard players set 板载兵 djzc.type 1
scoreboard players add 人手一把191 djzc.type 0
scoreboard players set 1 djzc.gameflow 1
#常量设置与旧存档缺省分数补建

team add starter
team modify starter color white
team add T
team modify T color dark_red
team add CT
team modify CT color dark_aqua
team modify T friendlyFire false
team modify T seeFriendlyInvisibles true
team modify T nametagVisibility hideForOtherTeams
team modify CT friendlyFire false
team modify CT seeFriendlyInvisibles true
team modify CT nametagVisibility hideForOtherTeams
#创建队伍

bossbar add djzc_game:time {translate:"djzc.bossbar.time",fallback:"剩余时间"}
bossbar set djzc_game:time max 900
bossbar set djzc_game:time style notched_10
bossbar set djzc_game:time players @a

bossbar add djzc_point:a "a"
bossbar set djzc_point:a max 60
bossbar set djzc_point:a style notched_6
bossbar set djzc_point:a name A

bossbar add djzc_point:b "b"
bossbar set djzc_point:b max 60
bossbar set djzc_point:b style notched_6
bossbar set djzc_point:b name B

bossbar add djzc_point:c "c"
bossbar set djzc_point:c max 60
bossbar set djzc_point:c style notched_6
bossbar set djzc_point:c name C

bossbar add djzc_point:d "d"
bossbar set djzc_point:d max 60
bossbar set djzc_point:d style notched_6
bossbar set djzc_point:d name D
#bossbar配置

team join starter @e[tag=c1]
team join starter @e[tag=c2]
team join starter @e[tag=c3]
team join starter @e[tag=d1]
team join starter @e[tag=d2]
team join starter @e[tag=d3]
#盔甲架入队调色

function djzc444:score/load
#分数制配置与旧存档阈值迁移

function djzc444:advancement/detection
#成就检测

execute unless score initialize djzc.option matches 1 run function djzc444:initialize
#首次启动时，执行初始化

function djzc191:game/lib_api_register
#将191模拟器常驻接入冬季战场API（放在首次初始化之后，避免分槽被初始化清空）

function djzc444:option/test_tool/dummy/load
#测试假人工具初始化