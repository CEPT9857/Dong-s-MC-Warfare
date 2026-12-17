# @s 为投掷者；调用时用 with entity @s 把投掷者 UUID 传入宏
# by @p[nbt={UUID:$(UUID)}] 在 as 迭代目标后仍能把伤害归属回投掷者
$execute if entity @s[team=CT] as @e[team=T,distance=..1] run damage @s 1000000000 djzc444:ggne by @p[nbt={UUID:$(UUID)}]
$execute if entity @s[team=T] as @e[team=CT,distance=..1] run damage @s 1000000000 djzc444:ggne by @p[nbt={UUID:$(UUID)}]
$execute if entity @s as @e[team=,distance=..1] run damage @s 1000000000 djzc444:ggne by @p[nbt={UUID:$(UUID)}]