execute if score @s TalentSort matches 10 run scoreboard players add @s purple_dye_count 1
execute unless score @s TalentSort matches 10 as @s run function props_songbing:effection/highlight/purple

advancement revoke @s only props_songbing:purple_dye_use