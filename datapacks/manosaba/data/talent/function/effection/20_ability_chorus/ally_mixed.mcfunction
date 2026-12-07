execute store result score @s chorus_roll run random value 1..10
execute if score @s chorus_roll matches 1 run effect give @s minecraft:regeneration 8 1
execute if score @s chorus_roll matches 2 run effect give @s minecraft:speed 8 1
execute if score @s chorus_roll matches 3 run effect give @s minecraft:resistance 8 1
execute if score @s chorus_roll matches 4 run effect give @s minecraft:haste 8 1
execute if score @s chorus_roll matches 5 run effect give @s minecraft:jump_boost 8 2
execute if score @s chorus_roll matches 6 run effect give @s minecraft:blindness 5 0
execute if score @s chorus_roll matches 7 run effect give @s minecraft:nausea 8 0
execute if score @s chorus_roll matches 8 run effect give @s minecraft:darkness 8 0
execute if score @s chorus_roll matches 9 run effect give @s minecraft:mining_fatigue 8 1
execute if score @s chorus_roll matches 10 run effect give @s minecraft:weakness 8 1