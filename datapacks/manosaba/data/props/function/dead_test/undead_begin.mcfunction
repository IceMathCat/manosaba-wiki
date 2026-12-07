execute store result score @s UndeadCount run time query gametime
scoreboard players add @s UndeadCount 1
summon minecraft:armor_stand ~ ~ ~ {Marker:true,Invisible:true,Silent:true,Tags:[props_undead],attributes:[{id:"minecraft:scale",base:0}]}
data modify entity @n[type=minecraft:armor_stand,tag=props_undead] Rotation set from entity @s Rotation
