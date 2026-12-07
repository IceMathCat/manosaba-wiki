execute as @e[type=arrow,limit=1,sort=nearest,nbt={HasBeenShot:0b}] at @s run summon minecraft:item_display ~ ~ ~ {Tags:["g2_bowvel_arrow_display"],billboard: "vertical", item: {count: 1, id: "minecraft:diamond_shovel"}, transformation: {left_rotation: [0.0f, 0.0f, 0.9238795f, 0.38268346f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [1.0f, 1.0f, 1.0f], translation: [0.0f, 0.0f, 0.0f]}}
execute as @e[type=arrow,limit=1,sort=nearest,nbt={HasBeenShot:0b}] run ride @e[type=item_display,tag=g2_bowvel_arrow_display,tag=!g2_bowvel_arrow_display_entity,limit=1,sort=nearest] mount @s
tag @e[type=arrow,limit=1,sort=nearest,nbt={HasBeenShot:0b}] add g2_bowvel_arrow_entity
#execute as @e[type=item_display,tag=g2_bowvel_arrow_display,tag=!g2_bowvel_arrow_entity,limit=1,sort=nearest] run function minigames:mini2/interaction_props/bowvel_arrow
advancement revoke @s only minigames:g2/m1_bowvel_check_use


#summon minecraft:item_display ~ ~ ~ {billboard: "vertical", item: {count: 1, id: "minecraft:diamond_shovel"}, transformation: {left_rotation: [0.0f, 0.0f, 0.9238795f, 0.38268346f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [1.0f, 1.0f, 1.0f], translation: [0.0f, 0.0f, 0.0f]}}