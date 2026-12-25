execute if score @s djzc191.rpm_step matches 0 run scoreboard players set @s djzc191.rpm_cd 1
execute if score @s djzc191.rpm_step matches 1 run scoreboard players set @s djzc191.rpm_cd 2
execute if score @s djzc191.rpm_step matches 2 run scoreboard players set @s djzc191.rpm_cd 2
execute if score @s djzc191.rpm_step matches 3 run scoreboard players set @s djzc191.rpm_cd 1
execute if score @s djzc191.rpm_step matches 4 run scoreboard players set @s djzc191.rpm_cd 2
scoreboard players add @s djzc191.rpm_step 1
execute if score @s djzc191.rpm_step matches 5.. run scoreboard players set @s djzc191.rpm_step 0
