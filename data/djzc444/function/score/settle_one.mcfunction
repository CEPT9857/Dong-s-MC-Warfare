scoreboard players add @s djzc.score 0
#先记录累计经验，再按1:1发放原版经验，避免死亡或换图清空经验
scoreboard players operation @s djzc.score_total += @s djzc.score
tellraw @s [{translate:"djzc.msg.score.settle",fallback:"本局得分：%1$s分，已按1:1转换为原版经验",color:"green",with:[{score:{name:"@s",objective:"djzc.score"}}]}]
tellraw @s [{translate:"djzc.msg.score.total",fallback:"累计经验：%1$s",color:"aqua",with:[{score:{name:"@s",objective:"djzc.score_total"}}]}]
execute if score @s djzc.score matches 1.. store result storage djzc:score_settle xp int 1 run scoreboard players get @s djzc.score
execute if score @s djzc.score matches 1.. run function djzc444:score/settle_xp with storage djzc:score_settle