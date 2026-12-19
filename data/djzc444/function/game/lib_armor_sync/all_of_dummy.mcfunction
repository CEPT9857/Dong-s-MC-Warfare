# 假人（mannequin）只有装备槽位，没有背包、光标和合成格
# 参数：filter = 完整物品谓词，modifier = 目标 item_modifier（同 all_of_player）

$execute if items entity @s armor.head $(filter) run item modify entity @s armor.head $(modifier)
$execute if items entity @s armor.chest $(filter) run item modify entity @s armor.chest $(modifier)
$execute if items entity @s armor.legs $(filter) run item modify entity @s armor.legs $(modifier)
$execute if items entity @s armor.feet $(filter) run item modify entity @s armor.feet $(modifier)
$execute if items entity @s weapon.mainhand $(filter) run item modify entity @s weapon.mainhand $(modifier)
$execute if items entity @s weapon.offhand $(filter) run item modify entity @s weapon.offhand $(modifier)