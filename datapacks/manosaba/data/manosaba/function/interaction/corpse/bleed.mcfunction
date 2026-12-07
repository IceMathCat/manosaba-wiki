
execute if score @s bleed_minus matches 0 at @s run function clues:blood/drop/blood_summon
execute unless score @s bleed_minus matches 1.. run scoreboard players set @s bleed_minus 40
scoreboard players remove @s bleed_minus 1
