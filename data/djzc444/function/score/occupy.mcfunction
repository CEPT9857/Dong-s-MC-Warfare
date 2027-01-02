#有效占领阶段内，圈内攻防双方玩家每秒+#occupy，无衰减无扣分
$scoreboard players operation @a[team=CT,gamemode=!spectator,x=$(x),y=$(y),z=$(z),dx=$(dx),dy=$(dy),dz=$(dz)] djzc.score += #occupy djzc.option
$scoreboard players operation @a[team=T,gamemode=!spectator,x=$(x),y=$(y),z=$(z),dx=$(dx),dy=$(dy),dz=$(dz)] djzc.score += #occupy djzc.option
scoreboard players operation #gain djzc.score_state = #occupy djzc.option
$execute as @a[team=CT,gamemode=!spectator,x=$(x),y=$(y),z=$(z),dx=$(dx),dy=$(dy),dz=$(dz)] run function djzc444:score/actionbar with storage djzc:score ab.occupy_ct.$(name)
$execute as @a[team=T,gamemode=!spectator,x=$(x),y=$(y),z=$(z),dx=$(dx),dy=$(dy),dz=$(dz)] run function djzc444:score/actionbar with storage djzc:score ab.occupy_t.$(name)