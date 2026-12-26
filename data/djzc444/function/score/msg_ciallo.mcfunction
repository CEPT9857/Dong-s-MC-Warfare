#默认不触发隐藏0d00
scoreboard players set #ciallo_hidden djzc.score_state 0
execute unless score game djzc.gameflow matches 1 run return fail
execute unless score map djzc.map matches 1..100 run return fail
execute unless entity @s[team=CT] unless entity @s[team=T] run return fail
function djzc444:score/msg_begin
scoreboard players operation #before djzc.score_state = @s djzc.score
#0721得分法基础概率：1..7→+0（7%），8..79→+7（72%），80..100→+21（21%）
execute store result score #roll djzc.score_state run random value 1..100
execute if score #roll djzc.score_state <= #c_cut1 djzc.option run scoreboard players operation @s djzc.score += #c_low djzc.option
execute if score #roll djzc.score_state > #c_cut1 djzc.option if score #roll djzc.score_state <= #c_cut2 djzc.option run scoreboard players operation @s djzc.score += #c_mid djzc.option
execute if score #roll djzc.score_state > #c_cut2 djzc.option run scoreboard players operation @s djzc.score += #c_high djzc.option
#+0分支再按13%触发隐藏0d00：+13并让播报文本变为深紫#0d0721
execute if score #roll djzc.score_state <= #c_cut1 djzc.option store result score #roll2 djzc.score_state run random value 1..100
execute if score #roll djzc.score_state <= #c_cut1 djzc.option if score #roll2 djzc.score_state <= #c_hidden_rate djzc.option run scoreboard players set #ciallo_hidden djzc.score_state 1
execute if score #ciallo_hidden djzc.score_state matches 1 run scoreboard players operation @s djzc.score += #c_hidden djzc.option
#敌方10秒内回复判定：对比最近一条Ciallo的阵营与时间
scoreboard players set #reply djzc.score_state 0
execute if entity @s[team=CT] if score #ciallo_team djzc.score_state matches 2 run scoreboard players set #reply djzc.score_state 1
execute if entity @s[team=T] if score #ciallo_team djzc.score_state matches 1 run scoreboard players set #reply djzc.score_state 1
scoreboard players operation #diff djzc.score_state = #clock djzc.score_state
scoreboard players operation #diff djzc.score_state -= #ciallo_time djzc.score_state
execute if score #diff djzc.score_state > #win_ciallo djzc.option run scoreboard players set #reply djzc.score_state 0
#回复得分：默认参数化0721得分法；备用模式100%→+21
execute if score #reply djzc.score_state matches 1 if score ciallo_reply djzc.option matches 1 run scoreboard players operation @s djzc.score += #c_high djzc.option
execute if score #reply djzc.score_state matches 1 unless score ciallo_reply djzc.option matches 1 store result score #roll3 djzc.score_state run random value 1..100
execute if score #reply djzc.score_state matches 1 unless score ciallo_reply djzc.option matches 1 if score #roll3 djzc.score_state <= #c_cut1 djzc.option run scoreboard players operation @s djzc.score += #c_low djzc.option
execute if score #reply djzc.score_state matches 1 unless score ciallo_reply djzc.option matches 1 if score #roll3 djzc.score_state > #c_cut1 djzc.option if score #roll3 djzc.score_state <= #c_cut2 djzc.option run scoreboard players operation @s djzc.score += #c_mid djzc.option
execute if score #reply djzc.score_state matches 1 unless score ciallo_reply djzc.option matches 1 if score #roll3 djzc.score_state > #c_cut2 djzc.option run scoreboard players operation @s djzc.score += #c_high djzc.option
#记录本次Ciallo的阵营与时间
scoreboard players operation #ciallo_time djzc.score_state = #clock djzc.score_state
execute if entity @s[team=CT] run scoreboard players set #ciallo_team djzc.score_state 1
execute if entity @s[team=T] run scoreboard players set #ciallo_team djzc.score_state 2
#本次Ciallo总得分（基础+隐藏+回复）大于0时提示
scoreboard players operation #gain djzc.score_state = @s djzc.score
scoreboard players operation #gain djzc.score_state -= #before djzc.score_state
function djzc444:score/actionbar with storage djzc:score ab.command