# Base engine layer: an aggressive bee loop reads like a small high-rev motor.
execute if score @s g4BoatSpeed matches 1200.. run playsound minecraft:block.beehive.work player @a ~ ~ ~ 0.11 0.50
execute if score @s g4BoatSpeed matches 6000.. run playsound minecraft:block.beehive.work player @a ~ ~ ~ 0.14 0.80
execute if score @s g4BoatSpeed matches 12000.. run playsound minecraft:block.beehive.work player @a ~ ~ ~ 0.18 1.10