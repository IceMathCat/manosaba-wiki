advancement revoke @s only props_tiroaw:luminol

execute store result score @s posX run data get entity @s Pos[0] 1000
execute store result score @s posY run data get entity @s Pos[1] 1000
execute store result score @s posZ run data get entity @s Pos[2] 1000

tag @s add luminol
execute at @s positioned ^ ^ ^1 summon marker run function props_tiroaw:asks/common/luminol/mark
tag @s remove luminol

schedule function props_tiroaw:asks/common/luminol/broken_detect 1t