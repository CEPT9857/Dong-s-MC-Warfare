$scoreboard players set $(out) djzc191.tmp 0
$execute if items entity @s armor.$(slot) minecraft:chainmail_$(piece) run scoreboard players set $(out) djzc191.tmp 4
$execute if items entity @s armor.$(slot) minecraft:iron_$(piece) run scoreboard players set $(out) djzc191.tmp 8
$execute if items entity @s armor.$(slot) minecraft:iron_$(piece) if items entity @s armor.$(slot) *[minecraft:enchantments~[{enchantments:"minecraft:protection",levels:{min:1}}]] run scoreboard players set $(out) djzc191.tmp 12
scoreboard players set #bp_chem djzc191.tmp 0
$execute if items entity @s armor.$(slot) minecraft:iron_$(piece) store result score #bp_chem djzc191.tmp run data get entity @s equipment.$(slot).components."minecraft:enchantments"."djzc444:chemical_protection" 1
$execute if items entity @s armor.$(slot) minecraft:iron_$(piece) if score #bp_chem djzc191.tmp matches 1.. run scoreboard players set $(out) djzc191.tmp 4
$execute if items entity @s armor.$(slot) minecraft:diamond_$(piece) run scoreboard players set $(out) djzc191.tmp 12
$execute if items entity @s armor.$(slot) minecraft:netherite_$(piece) run scoreboard players set $(out) djzc191.tmp 16
$execute if items entity @s armor.$(slot) *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:1}}]] if score $(out) djzc191.tmp matches ..3 run scoreboard players set $(out) djzc191.tmp 4
$execute if items entity @s armor.$(slot) *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:2}}]] if score $(out) djzc191.tmp matches ..7 run scoreboard players set $(out) djzc191.tmp 8
$execute if items entity @s armor.$(slot) *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:3}}]] if score $(out) djzc191.tmp matches ..11 run scoreboard players set $(out) djzc191.tmp 12
$execute if items entity @s armor.$(slot) *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:4}}]] if score $(out) djzc191.tmp matches ..15 run scoreboard players set $(out) djzc191.tmp 16
$execute if items entity @s armor.$(slot) *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:5}}]] if score $(out) djzc191.tmp matches ..23 run scoreboard players set $(out) djzc191.tmp 24
$execute if items entity @s armor.$(slot) *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:6}}]] if score $(out) djzc191.tmp matches ..75 run scoreboard players set $(out) djzc191.tmp 76
$execute if items entity @s armor.$(slot) *[minecraft:enchantments~[{enchantments:"djzc191:ballistic_protection",levels:{min:7}}]] if score $(out) djzc191.tmp matches ..85 run scoreboard players set $(out) djzc191.tmp 86
