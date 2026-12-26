execute unless score game djzc.gameflow matches 1 run return fail
execute unless score map djzc.map matches 1..100 run return fail
execute as @a[team=CT] run function djzc444:score/settle_one
execute as @a[team=T] run function djzc444:score/settle_one