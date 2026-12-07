scoreboard players add @s witchProg 1
execute if score @s dwitchProg matches 1..4 run return run scoreboard players set @s dwitchProg 0
execute if score @s dwitchProg matches 5.. run scoreboard players remove @s dwitchProg 5

