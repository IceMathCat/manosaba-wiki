advancement revoke @s only props:crystalball
tag @s add crystalball
effect give @a[scores={ready=1,dead=0},distance=..6,tag=!crystalball] minecraft:glowing 15 0 true
tag @s remove crystalball
tag @s add givecrystal
schedule function props:regive/common/crystalball/crystalball 2t
