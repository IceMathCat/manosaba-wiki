scoreboard players set @s pluginHiroEmaTimer 0
execute store result score @s pluginsRandom run random value 0..1
execute if score @s pluginsRandom matches 0 run effect give @s minecraft:regeneration 1 2 true
execute if score @s pluginsRandom matches 1 run damage @s 1 minecraft:magic
