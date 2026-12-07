scoreboard players set @s vacumm_cd 1200
scoreboard players set @s vacumm_active 0
tag @s add vacummcd
execute if score @s consume_MP matches 0..100 run effect give @s minecraft:speed 30 0 true

execute if score @s consume_MP matches 100..300 run effect give @s minecraft:saturation 2 1 true
execute if score @s consume_MP matches 100..300 run effect give @s minecraft:speed 30 0 true
execute if score @s consume_MP matches 100..300 run effect give @s minecraft:strength 30 0 true

execute if score @s consume_MP matches 300..500 run effect give @s minecraft:saturation 3 1 true
execute if score @s consume_MP matches 300..500 run effect give @s minecraft:speed 30 0 true
execute if score @s consume_MP matches 300..500 run effect give @s minecraft:strength 30 0 true
execute if score @s consume_MP matches 300..500 run effect give @s minecraft:regeneration 30 0 true

execute if score @s consume_MP matches 500.. run effect give @s minecraft:saturation 5 1 true
execute if score @s consume_MP matches 500.. run effect give @s minecraft:strength 30 0 true
execute if score @s consume_MP matches 500.. run effect give @s minecraft:speed 30 0 true
execute if score @s consume_MP matches 500.. run effect give @s minecraft:regeneration 30 0 true
execute if score @s consume_MP matches 500.. run effect give @s minecraft:resistance 30 1 true
scoreboard players set @s consume_MP 0