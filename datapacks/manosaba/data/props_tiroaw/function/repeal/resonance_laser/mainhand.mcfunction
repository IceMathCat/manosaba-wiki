
execute store result score @s posX run data get entity @s Pos[0] 10000
execute store result score @s posY run data get entity @s Pos[1] 10000
execute store result score @s posZ run data get entity @s Pos[2] 10000

tag @s add laser
data modify storage props_tiroaw:data UUID set from entity @s UUID
execute store result storage props_tiroaw:data num int 1 run random value 1..1000
execute at @s positioned ^ ^ ^1 summon marker run function props_tiroaw:effection/resonance_laser/summon with entity @s
tag @s remove laser

function props_tiroaw:asks/unique/resonance_laser/land_detect