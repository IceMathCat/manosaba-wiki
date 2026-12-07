particle minecraft:flame ~ ~ ~ 0 0 0 1 0 normal
scoreboard players add @s matchMarkerAge 1

execute if score @s matchMarkerAge matches 2.. as @a[scores={ready=1,dead=0},distance=0..1.5] run damage @s 0.1 in_fire
execute if score @s matchMarkerAge matches 2.. if entity @a[scores={ready=1,dead=0},distance=0..1.5] run kill @s

execute if score @s matchMarkerAge matches 2.. as @e[tag=ignitable,distance=0..1.5] run tag @s add ignited
execute if score @s matchMarkerAge matches 2.. if entity @e[tag=ignitable,distance=0..1.5] run kill @s

execute if score @s matchMarkerAge matches 200.. run kill @s