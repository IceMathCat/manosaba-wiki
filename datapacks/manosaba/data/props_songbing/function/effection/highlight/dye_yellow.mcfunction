execute unless score @s TalentSort matches 10 as @n[distance=0.01..,scores={dead=0}] run effect give @s minecraft:glowing 30 0 true
execute if score @s TalentSort matches 10 run scoreboard players add @s yellow_dye_count 1
advancement revoke @s only props_songbing:yellow_dye_use