execute store result score @s pluginsRandom run random value 0..3
execute if score @s pluginsRandom matches 0 run function plugins:effect/arisa/shoot_fire
