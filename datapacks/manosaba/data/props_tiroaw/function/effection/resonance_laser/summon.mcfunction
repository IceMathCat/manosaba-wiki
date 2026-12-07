
execute store result score @s posX run data get entity @s Pos[0] 10000
execute store result score @s posY run data get entity @s Pos[1] 10000
execute store result score @s posZ run data get entity @s Pos[2] 10000

execute at @s store result score @s posX run scoreboard players operation @s posX -= @p[tag=laser] posX
execute at @s store result score @s posY run scoreboard players operation @s posY -= @p[tag=laser] posY
execute at @s store result score @s posZ run scoreboard players operation @s posZ -= @p[tag=laser] posZ

execute as @p[tag=laser] at @s anchored eyes run summon arrow ^ ^ ^ {\
    LeftOwner:false,\
    NoGravity:true,\
    Invulnerable:true,\
    Silent:true,\
    life:1199,\
    damage:0.01,\
    Tags:[laser,uninitialized],\
    Passengers:[{\
        id:item_display,\
        Tags:[laser,uninitialized],\
        item:{\
            id:acacia_chest_boat,\
            components:{item_model:"manosaba:laser"}\
        },\
        transformation:{\
            left_rotation:[0.0f, 0.0f, 0.0f, 1.0f],\
            right_rotation: [0.0f, 0.0f, 0.0f, 1.0f],\
            scale: [1f, 1f, 1f],\
            translation: [0.0f, -0.5f, 0.0f]\
        }\
    }]\
}

#速度保存
execute at @s run scoreboard players operation @n[type=item_display,tag=laser,tag=uninitialized] posX = @s posX
execute at @s run scoreboard players operation @n[type=item_display,tag=laser,tag=uninitialized] posY = @s posY
execute at @s run scoreboard players operation @n[type=item_display,tag=laser,tag=uninitialized] posZ = @s posZ

execute as @p[tag=laser] anchored eyes positioned ^ ^ ^ run rotate @n[type=item_display,tag=laser,tag=uninitialized] facing ~ ~ ~

#速度赋予
execute at @s store result entity @n[type=arrow,tag=laser,tag=uninitialized] Motion[0] double 0.0006 run scoreboard players get @s posX
execute at @s store result entity @n[type=arrow,tag=laser,tag=uninitialized] Motion[1] double 0.0006 run scoreboard players get @s posY
execute at @s store result entity @n[type=arrow,tag=laser,tag=uninitialized] Motion[2] double 0.0006 run scoreboard players get @s posZ

tag @n[type=item_display,tag=laser,tag=uninitialized] remove uninitialized
tag @n[type=arrow,tag=laser,tag=uninitialized] remove uninitialized
kill @s
