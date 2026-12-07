execute at @s positioned ~ ~-0.5 ~ if entity @e[type=snowball,distance=..0.2,tag=X] if entity @e[type=snowball,distance=..0.2,tag=Y] if entity @e[type=snowball,distance=..0.2,tag=Z] run return 0

scoreboard players add @s stuck_timer 1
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

#tellraw @a {score:{objective:posX,tag:"@s"}}

execute at @s positioned ~ ~-0.5 ~ if entity @e[type=snowball,distance=..0.2,tag=X] run scoreboard players operation @n[type=item_display,tag=laser,tag=uninitialized] posX = @s posX
execute at @s positioned ~ ~-0.5 ~ if entity @e[type=snowball,distance=..0.2,tag=Y] run scoreboard players operation @n[type=item_display,tag=laser,tag=uninitialized] posY = @s posY
execute at @s positioned ~ ~-0.5 ~ if entity @e[type=snowball,distance=..0.2,tag=Z] run scoreboard players operation @n[type=item_display,tag=laser,tag=uninitialized] posZ = @s posZ
execute at @s positioned ~ ~-0.5 ~ unless entity @e[type=snowball,distance=..0.2,tag=X] run scoreboard players operation @n[type=item_display,tag=laser,tag=uninitialized] posX -= @s posX
execute at @s positioned ~ ~-0.5 ~ unless entity @e[type=snowball,distance=..0.2,tag=Y] run scoreboard players operation @n[type=item_display,tag=laser,tag=uninitialized] posY -= @s posY
execute at @s positioned ~ ~-0.5 ~ unless entity @e[type=snowball,distance=..0.2,tag=Z] run scoreboard players operation @n[type=item_display,tag=laser,tag=uninitialized] posZ -= @s posZ

execute as @n[type=item_display,tag=laser,tag=uninitialized] run function props_tiroaw:effection/resonance_laser/rotate/data_get
#速度赋予
execute at @s positioned ~ ~-0.5 ~ if entity @e[type=snowball,distance=..0.2,tag=X] store result entity @n[type=arrow,tag=laser,tag=uninitialized] Motion[0] double 0.0006 run scoreboard players get @s posX
execute at @s positioned ~ ~-0.5 ~ if entity @e[type=snowball,distance=..0.2,tag=Y] store result entity @n[type=arrow,tag=laser,tag=uninitialized] Motion[1] double 0.0006 run scoreboard players get @s posY
execute at @s positioned ~ ~-0.5 ~ if entity @e[type=snowball,distance=..0.2,tag=Z] store result entity @n[type=arrow,tag=laser,tag=uninitialized] Motion[2] double 0.0006 run scoreboard players get @s posZ
execute at @s positioned ~ ~-0.5 ~ unless entity @e[type=snowball,distance=..0.2,tag=X] store result entity @n[type=arrow,tag=laser,tag=uninitialized] Motion[0] double -0.0006 run scoreboard players get @s posX
execute at @s positioned ~ ~-0.5 ~ unless entity @e[type=snowball,distance=..0.2,tag=Y] store result entity @n[type=arrow,tag=laser,tag=uninitialized] Motion[1] double -0.0006 run scoreboard players get @s posY
execute at @s positioned ~ ~-0.5 ~ unless entity @e[type=snowball,distance=..0.2,tag=Z] store result entity @n[type=arrow,tag=laser,tag=uninitialized] Motion[2] double -0.0006 run scoreboard players get @s posZ
execute at @s run scoreboard players operation @n[type=item_display,tag=laser,tag=uninitialized] stuck_timer = @s stuck_timer

tag @n[type=item_display,tag=laser,tag=uninitialized] remove uninitialized
tag @n[type=arrow,tag=laser,tag=uninitialized] remove uninitialized

execute at @s positioned ~ ~-0.5 ~ run kill @n[type=snowball,tag=X,distance=..0.2]
execute at @s positioned ~ ~-0.5 ~ run kill @n[type=snowball,tag=Y,distance=..0.2]
execute at @s positioned ~ ~-0.5 ~ run kill @n[type=snowball,tag=Z,distance=..0.2]

kill @s