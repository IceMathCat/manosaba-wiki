
execute store result score @s posY run data get entity @s Pos[1] 1000
execute store result storage manoasba:interaction posY double 0.001 run scoreboard players add @s posY 500
data modify storage manoasba:interaction UUID set from entity @s UUID
execute as @s run function manosaba:interaction/corpse/carry_effect_tp with storage manoasba:interaction
