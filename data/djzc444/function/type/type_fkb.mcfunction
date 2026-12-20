clear @s
#清理物品，防止出错
execute as @s run function djzc444:type/suit/suit_fkb
#发白板盔甲
function djzc444:weapon/wea_nova
function djzc444:weapon/wea_sanlian3
give @s minecraft:golden_apple 32
function djzc666:weapon/missile_ga
give @s tipped_arrow[potion_contents={custom_effects:[{id:"poison",amplifier:5,duration:600},{id:wither,amplifier:5,duration:600}]}] 96
function djzc444:weapon/wea_frag_boom
give @s tipped_arrow[potion_contents={potion:"weakness",custom_effects:[{id:slow_falling,duration:600},{id:glowing,duration:600},{id:hunger,amplifier:5,duration:600}]}] 96

function djzc444:tag_clear
tag @s add GF
tag @s add fkb
tellraw @s {translate:"djzc.msg.what_type_now",fallback:"当前的兵种是：%1$s",color:"green",with:[{translate:"djzc.type_fkb",fallback:"防空兵",color:green}]}
#tag相关操作

#发完装备、tag 就位后立刻同步一次，不等下一秒；second 仍在兜底
function djzc444:game/lib_armor_sync
#给个成就
advancement grant @s only djzc444:fight/class_fkb
#运行一些其他该运行的函数
function #djzc999:on_class_change