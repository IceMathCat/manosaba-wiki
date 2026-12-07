
execute at @s run summon arrow ~ ~-0.5 ~ {\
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


#say x
#tellraw @a {score:{objective:posX,name:"@s"}}

execute at @s run scoreboard players operation @n[type=item_display,tag=laser,tag=uninitialized] posX -= @s posX
execute at @s run scoreboard players operation @n[type=item_display,tag=laser,tag=uninitialized] posY = @s posY
execute at @s run scoreboard players operation @n[type=item_display,tag=laser,tag=uninitialized] posZ = @s posZ
execute at @s run scoreboard players operation @n[type=item_display,tag=laser,tag=uninitialized] stuck_timer = @s stuck_timer

execute as @n[type=item_display,tag=laser,tag=uninitialized] run function props_tiroaw:effection/resonance_laser/rotate/data_get

#速度赋予
execute at @s store result entity @n[type=arrow,tag=laser,tag=uninitialized] Motion[0] double -0.0006 run scoreboard players get @s posX
execute at @s store result entity @n[type=arrow,tag=laser,tag=uninitialized] Motion[1] double 0.0006 run scoreboard players get @s posY
execute at @s store result entity @n[type=arrow,tag=laser,tag=uninitialized] Motion[2] double 0.0006 run scoreboard players get @s posZ

tag @n[type=item_display,tag=laser,tag=uninitialized] remove uninitialized
tag @n[type=arrow,tag=laser,tag=uninitialized] remove uninitialized

kill @s