clear @s
#清理物品，防止出错
execute as @s run function djzc444:type/suit/suit_ltjd
#发白板盔甲

give @s iron_sword[enchantments={sharpness:90,knockback:1,fire_aspect:2},unbreakable={},custom_name={translate:"djzc.type_ltjd.sword",fallback:"裁纸刀"}]
function djzc444:weapon/wea_sanlian_fly
give @s minecraft:golden_apple 32
give @s minecraft:ender_pearl[custom_name={translate:"djzc.type_ltjd.ender_pearl",fallback:"（这是装置的一部分）"}] 16
function djzc666:weapon/rocket_ltjd
function djzc666:weapon/missile_ag
give @s firework_rocket[fireworks={flight_duration:2}] 128
give @s lingering_potion[potion_contents={custom_effects:[{id:"instant_damage",amplifier:4,duration:600}]}] 7
function djzc444:weapon/rocket_10
function djzc666:weapon/missile_aa
function djzc444:weapon/wea_jam_egg
give @s tipped_arrow[potion_contents={custom_effects:[{id:"poison",amplifier:5,duration:600},{id:wither,amplifier:5,duration:600}]}] 96

function djzc444:tag_clear
tag @s add AF
tag @s add ltjd
tellraw @s {translate:"djzc.msg.what_type_now",fallback:"当前的兵种是：%1$s",color:"green",with:[{translate:"djzc.type_ltjd",fallback:"航空兵",color:aqua}]}
#tag相关操作

function djzc444:game/music_af
#一阵强劲的音乐响起

#发完装备、tag 就位后立刻同步一次，不等下一秒；second 仍在兜底
function djzc444:game/lib_armor_sync
#给个成就
advancement grant @s only djzc444:fight/class_ltjd
#运行一些其他该运行的函数
function #djzc999:on_class_change