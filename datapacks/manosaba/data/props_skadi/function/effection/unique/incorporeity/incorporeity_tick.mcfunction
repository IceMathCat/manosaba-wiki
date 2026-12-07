attribute @s minecraft:max_health base set 4
attribute @s minecraft:max_absorption base set 0
effect give @s resistance infinite 4 true
particle minecraft:soul ~ ~1 ~ 0.3 0.6 0.3 0.001 4 normal
particle minecraft:enchant ~ ~1 ~ 0.3 0.6 0.3 0.001 4 normal
effect give @s invisibility infinite 0 true
effect clear @s minecraft:absorption
execute if score @s Health matches 5.. run damage @s 1 out_of_world

execute if score @s deadtest matches 1.. run scoreboard players reset @s incorporeityStatus