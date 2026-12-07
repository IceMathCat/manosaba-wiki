
execute store result score @s posX run data get entity @s Pos[0] 1000
execute store result score @s posY run data get entity @s Pos[1] 1000
execute store result score @s posZ run data get entity @s Pos[2] 1000

execute at @s store result score @s posX run scoreboard players operation @s posX -= @p[tag=luminol] posX
execute at @s store result score @s posY run scoreboard players operation @s posY -= @p[tag=luminol] posY
execute at @s store result score @s posZ run scoreboard players operation @s posZ -= @p[tag=luminol] posZ

execute as @p[tag=luminol] at @s anchored eyes run summon splash_potion ^ ^ ^1 {Item:{id:splash_potion,components:{item_model:"manosaba:luminol"}},Tags:[luminol],LeftOwner:false,Motion:[0.0,0.0,0.0],Passengers:[{id:item_display,Tags:[luminol]}]}

execute at @s store result entity @n[type=splash_potion,tag=luminol] Motion[0] double 0.0007 run scoreboard players get @s posX
execute at @s store result entity @n[type=splash_potion,tag=luminol] Motion[1] double 0.0007 run scoreboard players get @s posY
execute at @s store result entity @n[type=splash_potion,tag=luminol] Motion[2] double 0.0007 run scoreboard players get @s posZ

kill @s