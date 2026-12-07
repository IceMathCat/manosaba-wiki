scoreboard players add @s g3creeperTimer 1
execute if score @s g3creeperTimer matches 60.. if entity @s[nbt={powered:0b}] run summon minecraft:tnt ~ ~ ~ {fuse:0,explosion_power:5,Tags:["g3_tnt"]}
execute if score @s g3creeperTimer matches 60.. if entity @s[nbt={powered:1b}] run summon minecraft:tnt ~ ~ ~ {fuse:0,explosion_power:8,Tags:["g3_tnt"]}
execute if score @s g3creeperTimer matches 60.. if entity @s[nbt={powered:1b}] run particle minecraft:explosion ~ ~ ~ 3 3 3 1 50 normal
execute if score @s g3creeperTimer matches 60.. if entity @s[nbt={powered:1b}] run particle minecraft:flame ~ ~ ~ 3 3 3 0.3 300 normal
execute if score @s g3creeperTimer matches 60.. if entity @s[nbt={powered:1b}] run playsound minecraft:item.trident.thunder player @a ~ ~ ~ 8 1
execute if score @s g3creeperTimer matches 60.. run tp @s ~ ~-1000 ~
execute if score @s g3creeperTimer matches 60.. run kill @s