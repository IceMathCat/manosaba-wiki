execute store result score @s pluginsRandom run random value 0..4
execute if score @s pluginsRandom matches 0 run effect give @s minecraft:absorption 6 0 true
