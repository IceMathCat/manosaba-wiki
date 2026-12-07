tag @s add off_laser
execute store result score @s power_point run data get entity @s equipment.offhand.components."minecraft:damage"
execute if score @s power_point matches 10.. run return run schedule function props_tiroaw:regive/unique/resonance_laser/detect 1t

execute store result score @s posX run data get entity @s Pos[0] 10000
execute store result score @s posY run data get entity @s Pos[1] 10000
execute store result score @s posZ run data get entity @s Pos[2] 10000

tag @s add laser
execute at @s positioned ^ ^ ^1 summon marker run function props_tiroaw:effection/resonance_laser/summon with entity @s
tag @s remove laser

scoreboard players add @s power_point 1
schedule function props_tiroaw:regive/unique/resonance_laser/detect 1t

schedule function props_tiroaw:asks/unique/resonance_laser/land_detect 1t