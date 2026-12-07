execute at @e[type=armor_stand,tag=magnet_bomb_marker,distance=..5] as @e[type=armor_stand,tag=magnet_bomb_marker,distance=..5] run particle minecraft:explosion ~ ~1 ~ 0.5 0.5 0.5 0.1 3
execute at @e[type=minecraft:armor_stand,tag=magnet_bomb_marker,sort=nearest] as @e[type=armor_stand,tag=magnet_bomb_marker,distance=..5] run playsound entity.generic.explode master @a ~ ~ ~ 1
execute as @e[tag=host] run function props_mtiao:effection/magent_bomb/kill
