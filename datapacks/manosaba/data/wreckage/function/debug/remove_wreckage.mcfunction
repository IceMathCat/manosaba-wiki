scoreboard players set @s role 4
attribute @s scale base set 1.5
effect clear @s minecraft:resistance
effect clear @s minecraft:invisibility
execute store result storage manosaba:wreckage num int 1 run scoreboard players get @s num
execute as @s at @s run function wreckage:debug/r_w with storage manosaba:wreckage

