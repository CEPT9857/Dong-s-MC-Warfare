execute if score game djzc.gameflow matches 1 run function djzc444:game/time_game
#游戏主时钟
function djzc444:game/time_custom
#常驻时钟
execute if score game djzc.gameflow matches 0 run function djzc444:game/game_prepare
#准备系统

execute as @a[gamemode=survival] run gamemode adventure
#把所有生存模式玩家改成冒险模式，防止玩家拆掉地图

scoreboard players enable @a djzc.ctmsg
scoreboard players enable @a djzc.tmsg
scoreboard players enable @a djzc.prepare
scoreboard players enable @a djzc.option
scoreboard players enable @a djzc.type_choose
scoreboard players enable @a djzc.tp
scoreboard players enable @a djzc.eula
scoreboard players enable @a djzc.map
#开放trigger类计分板权限

function djzc444:game/game_teammsg
function djzc444:game/game_userbook
function djzc777:tutorial/option
execute as @a if score @s djzc.r_click7 >= 1 djzc.r_click7 run function djzc444:game/lib_books
#步话机/成员用书/管理用书/新手教程按钮
execute if score debug djzc.option matches 0 as @a[predicate=djzc444:height_under40] run function djzc444:game/game_type_choose
#兵种选择系统
execute if score debug djzc.option matches 1 as @a run function djzc444:game/game_type_choose
#debug兵种选择系统
execute if score debug djzc.option matches 0 as @a[predicate=djzc444:height_under40] run function djzc444:game/game_tp_system
#传送系统
execute if score debug djzc.option matches 1 as @a run function djzc444:game/game_tp_system
#debug传送系统

execute as @a at @s unless score @s djzc.join matches 0 run function djzc444:game/game_eula
#通过玩家上线检测，触发EULA
#但是有限制，服务器重启后的重连不会触发，需要退出再重进才行

execute as @a at @s if score @s djzc.eula matches -1 run function djzc444:option/do_eula
#EULA后（eula=-1）选择阵营

execute as @a[predicate=djzc444:select_fly,predicate=djzc444:jump_sneak] run function djzc444:game/lib_fly
#一键三连航空版/骑兵枪 垂直机动检测

function djzc444:game/lib_nova
#新星
function djzc444:game/lib_sanlian3
#一键三连 MK·III

function djzc444:game/lib_boom_marker
#轰炸指示器

#雷枪已改为 consume_item 成就触发，不再由 tick 轮询

#function djzc444:game/lib_bzd
#新版板载弹（制作中）

function djzc444:game/lib_smoke
#烟雾弹

function djzc444:game/lib_allay_drone
function djzc444:game/lib_swarm_drones
#无人机系统
function djzc444:game/lib_jam_egg
#干扰弹

#化学防护面具：按“非头部”规则，掉在地上的 item 实体也立刻改回单独模型
#每秒的 kill @e[type=item] 会清掉落物，所以这里必须每 tick 扫一次
execute as @e[type=minecraft:item] if items entity @s contents minecraft:paper[enchantments~[{enchantments:"djzc444:chemical_protection",levels:{min:1}}]] run item modify entity @s contents djzc444:cbrn_mask_standalone

function djzc444:game/death_scoreboard
#阵亡计分板

execute if score A djzc.gameflow matches 0 run function djzc444:points/x_point with storage djzc:map a_point
execute if score B djzc.gameflow matches 0 run function djzc444:points/x_point with storage djzc:map b_point
execute if score C djzc.gameflow matches 1 run function djzc444:points/x_point with storage djzc:map c_point
execute if score D djzc.gameflow matches 1 run function djzc444:points/x_point with storage djzc:map d_point
#占点系统
execute if score B+ djzc.gameflow matches 1 run function djzc444:game/game_starter_x with storage djzc:map c1
execute if score B+ djzc.gameflow matches 1 run function djzc444:game/game_starter_x with storage djzc:map c2
execute if score B+ djzc.gameflow matches 1 run function djzc444:game/game_starter_x with storage djzc:map c3

execute if score C+ djzc.gameflow matches 1 run function djzc444:game/game_starter_x with storage djzc:map d1
execute if score C+ djzc.gameflow matches 1 run function djzc444:game/game_starter_x with storage djzc:map d2
execute if score C+ djzc.gameflow matches 1 run function djzc444:game/game_starter_x with storage djzc:map d3
#启动器系统