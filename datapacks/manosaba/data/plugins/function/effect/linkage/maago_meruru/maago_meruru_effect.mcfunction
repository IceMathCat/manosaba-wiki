scoreboard players set @s pluginMaagoMeruruTimer 0
execute store result score @s pluginsRandom run random value 0..1
execute if score @s pluginsRandom matches 0 run scoreboard players add @s dwitchProg 6
execute if score @s pluginsRandom matches 1 run scoreboard players remove @s dwitchProg 6
