scoreboard players add @s g2creeperTimer 1
execute if score @s g2creeperTimer matches 20.. run summon minecraft:tnt ~ ~ ~ {fuse:0,explosion_power:6,Tags:["g2m3_tnt"]}
execute if score @s g2creeperTimer matches 20.. run tp @s ~ ~-1000 ~
execute if score @s g2creeperTimer matches 20.. run kill @s