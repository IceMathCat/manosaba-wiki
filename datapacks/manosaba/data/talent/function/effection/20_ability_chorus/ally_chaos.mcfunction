execute store result score @s chorus_roll run random value 1..10
execute if score @s chorus_roll matches 1 run effect give @s minecraft:regeneration 10 2
execute if score @s chorus_roll matches 2 run effect give @s minecraft:resistance 10 2
execute if score @s chorus_roll matches 3 run effect give @s minecraft:blindness 8 1
execute if score @s chorus_roll matches 4 run effect give @s minecraft:nausea 10 0
execute if score @s chorus_roll matches 5 run effect give @s minecraft:darkness 10 0
execute if score @s chorus_roll matches 6 run effect give @s minecraft:mining_fatigue 10 2
execute if score @s chorus_roll matches 7 run effect give @s minecraft:weakness 10 2
execute if score @s chorus_roll matches 8 run effect give @s minecraft:slowness 10 2
execute if score @s chorus_roll matches 9 run effect give @s minecraft:blindness 5 0
execute if score @s chorus_roll matches 10 run effect give @s minecraft:nausea 10 0