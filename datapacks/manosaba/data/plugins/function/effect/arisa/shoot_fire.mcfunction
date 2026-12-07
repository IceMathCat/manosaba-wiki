tag @s remove shoot_fire

summon armor_stand ^ ^ ^1 {Tags:[arisa_fire],Marker:true,Invisible:true,Silent:true}
execute store result score @s pluginRotationX run data get entity @n[type=armor_stand,tag=arisa_fire] Pos[0] 1000
execute store result score @s pluginRotationY run data get entity @n[type=armor_stand,tag=arisa_fire] Pos[1] 1000
execute store result score @s pluginRotationZ run data get entity @n[type=armor_stand,tag=arisa_fire] Pos[2] 1000
kill @n[type=armor_stand,tag=arisa_fire]

execute store result score @s pluginTempX run data get entity @s Pos[0] 1000
execute store result score @s pluginTempY run data get entity @s Pos[1] 1000
execute store result score @s pluginTempZ run data get entity @s Pos[2] 1000

scoreboard players operation @s pluginRotationX -= @s pluginTempX
scoreboard players operation @s pluginRotationY -= @s pluginTempY
scoreboard players operation @s pluginRotationZ -= @s pluginTempZ

execute anchored eyes run summon minecraft:arrow ^ ^ ^ {Tags:[arisa_fire],damage:0.5,Fire:32767,pickup:0,Silent:true}
execute store result entity @n[type=minecraft:arrow,tag=arisa_fire] Motion[0] double 0.005 run scoreboard players get @s pluginRotationX
execute store result entity @n[type=minecraft:arrow,tag=arisa_fire] Motion[1] double 0.005 run scoreboard players get @s pluginRotationY
execute store result entity @n[type=minecraft:arrow,tag=arisa_fire] Motion[2] double 0.005 run scoreboard players get @s pluginRotationZ
tag @n[type=minecraft:arrow,tag=arisa_fire] remove arisa_fire
