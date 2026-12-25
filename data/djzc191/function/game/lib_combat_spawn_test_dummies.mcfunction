# 一键在玩家正前方5格水平位置召唤3名20HP甲弹对比测试假人
# 左：无甲靶(L=0，严格3枪死) | 中：原版保护IV全甲靶(L=0，验证无视原版护甲与原版保护，仍3枪死) | 右：防弹保护IV全甲靶(L=16，严格6枪死)
tag @s add djzc191.dummy_caller

# 左靶：无甲对照靶(20HP·3枪死)
execute rotated ~ 0 positioned ^-2.5 ^ ^5 run summon minecraft:mannequin ~ ~ ~ {Tags:["djzc191.test_dummy","djzc191.dummy_init"],immovable:1b,hide_description:1b,CustomNameVisible:1b,CustomName:{translate:"djzc191.entity.dummy.unarmored",fallback:"无甲靶(20HP·3枪死)",color:"green"},attributes:[{id:"minecraft:max_health",base:20.0d},{id:"minecraft:knockback_resistance",base:1.0d}],Health:20.0f}
execute as @e[type=minecraft:mannequin,tag=djzc191.dummy_init,limit=1] at @s run tp @s ~ ~ ~ facing entity @a[tag=djzc191.dummy_caller,limit=1] eyes
tag @e[tag=djzc191.dummy_init] remove djzc191.dummy_init

# 中靶：原版满保护全甲验证靶(穿下界合金+保护IV+弹射物保护IV，无防弹保护，仍3枪死)
execute rotated ~ 0 positioned ^ ^ ^5 run summon minecraft:mannequin ~ ~ ~ {Tags:["djzc191.test_dummy","djzc191.dummy_init"],immovable:1b,hide_description:1b,CustomNameVisible:1b,CustomName:{translate:"djzc191.entity.dummy.vanilla_prot4",fallback:"原版保护IV全甲靶(仍3枪死)",color:"yellow"},attributes:[{id:"minecraft:max_health",base:20.0d},{id:"minecraft:knockback_resistance",base:1.0d}],Health:20.0f}
item replace entity @e[type=minecraft:mannequin,tag=djzc191.dummy_init,limit=1] armor.head with minecraft:netherite_helmet[minecraft:enchantments={"minecraft:protection":4,"minecraft:projectile_protection":4},minecraft:unbreakable={}]
item replace entity @e[type=minecraft:mannequin,tag=djzc191.dummy_init,limit=1] armor.chest with minecraft:netherite_chestplate[minecraft:enchantments={"minecraft:protection":4,"minecraft:projectile_protection":4},minecraft:unbreakable={}]
item replace entity @e[type=minecraft:mannequin,tag=djzc191.dummy_init,limit=1] armor.legs with minecraft:netherite_leggings[minecraft:enchantments={"minecraft:protection":4,"minecraft:projectile_protection":4},minecraft:unbreakable={}]
item replace entity @e[type=minecraft:mannequin,tag=djzc191.dummy_init,limit=1] armor.feet with minecraft:netherite_boots[minecraft:enchantments={"minecraft:protection":4,"minecraft:projectile_protection":4},minecraft:unbreakable={}]
execute as @e[type=minecraft:mannequin,tag=djzc191.dummy_init,limit=1] at @s run tp @s ~ ~ ~ facing entity @a[tag=djzc191.dummy_caller,limit=1] eyes
tag @e[tag=djzc191.dummy_init] remove djzc191.dummy_init

# 右靶：防弹保护IV全甲靶(L=16，单发3.5HP，严格6枪死)
execute rotated ~ 0 positioned ^2.5 ^ ^5 run summon minecraft:mannequin ~ ~ ~ {Tags:["djzc191.test_dummy","djzc191.dummy_init"],immovable:1b,hide_description:1b,CustomNameVisible:1b,CustomName:{translate:"djzc191.entity.dummy.ballistic_prot4",fallback:"防弹保护IV全甲靶(6枪死)",color:"aqua"},attributes:[{id:"minecraft:max_health",base:20.0d},{id:"minecraft:knockback_resistance",base:1.0d}],Health:20.0f}
item replace entity @e[type=minecraft:mannequin,tag=djzc191.dummy_init,limit=1] armor.head with minecraft:netherite_helmet[minecraft:enchantments={"djzc191:ballistic_protection":4},minecraft:unbreakable={}]
item replace entity @e[type=minecraft:mannequin,tag=djzc191.dummy_init,limit=1] armor.chest with minecraft:netherite_chestplate[minecraft:enchantments={"djzc191:ballistic_protection":4},minecraft:unbreakable={}]
item replace entity @e[type=minecraft:mannequin,tag=djzc191.dummy_init,limit=1] armor.legs with minecraft:netherite_leggings[minecraft:enchantments={"djzc191:ballistic_protection":4},minecraft:unbreakable={}]
item replace entity @e[type=minecraft:mannequin,tag=djzc191.dummy_init,limit=1] armor.feet with minecraft:netherite_boots[minecraft:enchantments={"djzc191:ballistic_protection":4},minecraft:unbreakable={}]
execute as @e[type=minecraft:mannequin,tag=djzc191.dummy_init,limit=1] at @s run tp @s ~ ~ ~ facing entity @a[tag=djzc191.dummy_caller,limit=1] eyes
tag @e[tag=djzc191.dummy_init] remove djzc191.dummy_init

tag @s remove djzc191.dummy_caller
tellraw @s ["",{"translate":"djzc191.msg.dummy.title","fallback":"[甲弹测试] ","color":"aqua","bold":true},{"translate":"djzc191.msg.dummy.body","fallback":"已在前方生成3名20HP对比靶：左无甲3枪死 / 中原版保护IV3枪死 / 右防弹保护IV6枪死。","color":"gray"}]
