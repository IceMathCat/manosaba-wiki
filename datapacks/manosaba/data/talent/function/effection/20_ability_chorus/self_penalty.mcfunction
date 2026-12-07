# 第一个随机debuff
execute store result score @s chorus_roll run random value 1..5
execute if score @s chorus_roll matches 1 run effect give @s minecraft:blindness 5 0
execute if score @s chorus_roll matches 2 run effect give @s minecraft:nausea 8 0
execute if score @s chorus_roll matches 3 run effect give @s minecraft:darkness 8 0
execute if score @s chorus_roll matches 4 run effect give @s minecraft:mining_fatigue 8 1
execute if score @s chorus_roll matches 5 run effect give @s minecraft:weakness 8 1

# 负担 ≥ 6 追加第二个debuff
execute if score #burden tmp matches 6.. store result score @s chorus_roll run random value 1..5
execute if score #burden tmp matches 6.. if score @s chorus_roll matches 1 run effect give @s minecraft:blindness 5 0
execute if score #burden tmp matches 6.. if score @s chorus_roll matches 2 run effect give @s minecraft:nausea 8 0
execute if score #burden tmp matches 6.. if score @s chorus_roll matches 3 run effect give @s minecraft:darkness 8 0
execute if score #burden tmp matches 6.. if score @s chorus_roll matches 4 run effect give @s minecraft:mining_fatigue 8 1
execute if score #burden tmp matches 6.. if score @s chorus_roll matches 5 run effect give @s minecraft:weakness 8 1

# 负担 ≥ 6 时 15% 概率即死
execute if score #burden tmp matches 6.. store result score @s chorus_roll run random value 1..100
execute if score #burden tmp matches 6.. if score @s chorus_roll matches 1..15 run function talent:effection/20_ability_chorus/death