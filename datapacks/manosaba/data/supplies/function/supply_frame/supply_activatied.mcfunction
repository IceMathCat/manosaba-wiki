
$execute as @e[type=armor_stand,tag=supply,scores={surveyenable=1},limit=$(clear_count),sort=random] at @s unless entity @a[scores={dead=0,ready=1},distance=..8] run scoreboard players set @s surveyenable 0
scoreboard players set #supplies:frame supply_timer 0
scoreboard players set #supplies:frame supply_count 0
execute as @e[type=armor_stand,tag=supply,scores={surveyenable=1}] run scoreboard players add #supplies:frame supply_count 1
$execute if score #supplies:frame supply_count matches ..$(limit) run execute as @e[type=armor_stand,tag=supply,limit=$(count),sort=random] run scoreboard players set @s surveyenable 1