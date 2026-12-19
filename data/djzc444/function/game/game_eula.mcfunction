#玩家上线时触发
scoreboard players set @s djzc.join 0
#重置上线标记：在线期间保持 0；玩家退出后 leave_game 统计项自动 +1，重连时再次触发

#欢迎消息
tellraw @s [{translate:"djzc.msg.join_djzc",fallback:"%1$s，欢迎回到冬季战场！",with:[{selector:"@s"}]}]
#旁观者一键加入战斗
execute if entity @s[gamemode=spectator] run tellraw @s [{translate:"djzc.msg.click_frame",fallback:"[ %1$s ]",with:[{translate:"djzc.msg.join_djzc_spectator",fallback:"检测到您处于旁观模式，点此一键回到配装处，加入战斗",color:"aqua",underlined:true}],click_event:{action:"run_command",command:"trigger djzc.option set 19"}}]

execute unless score @s djzc.eula matches 1 run dialog show @s djzc444:eula_notice
execute unless score @s djzc.eula matches 1 run function djzc444:weapon/book_userbook
execute unless score @s djzc.eula matches 1 run tellraw @s {"translate": "djzc.dialog.wiki.before_play.body1","fallback":"温馨提示：冬季战场的大多数用户操作基于对话框系统，如果出现了对话框被截断等问题，请调整游戏视频设置，将界面大小控制在您的屏幕以内","color":"yellow"}
#对未同意EULA的玩家显示欢迎界面
