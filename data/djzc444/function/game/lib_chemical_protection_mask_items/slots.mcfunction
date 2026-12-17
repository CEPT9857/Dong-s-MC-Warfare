# 头槽以外的固定槽位
$execute if items entity @s weapon.mainhand $(filter) run item modify entity @s weapon.mainhand $(modifier)
$execute if items entity @s weapon.offhand $(filter) run item modify entity @s weapon.offhand $(modifier)
$execute if items entity @s player.cursor $(filter) run item modify entity @s player.cursor $(modifier)
$execute if items entity @s player.crafting.0 $(filter) run item modify entity @s player.crafting.0 $(modifier)
$execute if items entity @s player.crafting.1 $(filter) run item modify entity @s player.crafting.1 $(modifier)
$execute if items entity @s player.crafting.2 $(filter) run item modify entity @s player.crafting.2 $(modifier)
$execute if items entity @s player.crafting.3 $(filter) run item modify entity @s player.crafting.3 $(modifier)