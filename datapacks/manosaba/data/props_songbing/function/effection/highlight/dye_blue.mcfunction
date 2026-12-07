execute unless score @s TalentSort matches 10 run effect give @s absorption 60 0 true
execute if score @s TalentSort matches 10 run scoreboard players add @s blue_dye_count 1
advancement revoke @s only props_songbing:blue_dye_use