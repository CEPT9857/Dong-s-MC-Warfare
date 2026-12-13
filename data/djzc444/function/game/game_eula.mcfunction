#玩家上线时触发
scoreboard players set @s djzc.join 0
#重置上线标记：在线期间保持 0；玩家退出后 leave_game 统计项自动 +1，重连时再次触发

execute unless score @s djzc.eula matches 1 run dialog show @s djzc444:eula_notice
execute unless score @s djzc.eula matches 1 run function djzc444:weapon/book_userbook
execute unless score @s djzc.eula matches 1 run tellraw @s {"translate": "djzc.dialog.wiki.before_play.body1","fallback":"温馨提示：冬季战场的大多数用户操作基于对话框系统，如果出现了对话框被截断等问题，请调整游戏视频设置，将界面大小控制在您的屏幕以内","color":"yellow"}
#对未同意EULA的玩家显示欢迎界面
