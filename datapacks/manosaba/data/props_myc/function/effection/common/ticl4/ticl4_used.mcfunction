#advance
advancement revoke @s only props_myc:ticl4

#summon bullet
execute as @s at @s anchored eyes positioned ^ ^ ^0.4 run summon arrow ~ ~ ~ {Tags:["summon","ticl4"],Silent:1b,SoundEvent:intentionally_empty,pickup:0,Passengers:[{id:"item",PickupDelay:32767,Invulnerable:1b,Tags:["ticl4_display"],Item:{id:"dirt",components:{\
    item_model:"minecraft:brown_candle",\
}}}]}

#summon pos maker
execute as @s at @s positioned ^ ^ ^1 run summon marker ~ ~ ~ {Tags:["ticl4_pos","summon"]}

##motion calc
#ticl4
execute at @s as @n[type=arrow,tag=summon,tag=ticl4] store result score @s posX run data get entity @n[type=marker,tag=summon,tag=ticl4_pos] Pos[0] 1000
execute at @s as @n[type=arrow,tag=summon,tag=ticl4] store result score @s posY run data get entity @n[type=marker,tag=summon,tag=ticl4_pos] Pos[1] 1000
execute at @s as @n[type=arrow,tag=summon,tag=ticl4] store result score @s posZ run data get entity @n[type=marker,tag=summon,tag=ticl4_pos] Pos[2] 1000
#player
execute store result score @s posX run data get entity @s Pos[0] 1000
execute store result score @s posY run data get entity @s Pos[1] 1000
execute store result score @s posZ run data get entity @s Pos[2] 1000
#ticl4 minus
scoreboard players operation @n[type=arrow,tag=summon,tag=ticl4] posX -= @s posX
scoreboard players operation @n[type=arrow,tag=summon,tag=ticl4] posY -= @s posY
scoreboard players operation @n[type=arrow,tag=summon,tag=ticl4] posZ -= @s posZ
#motion wiritten
execute as @n[type=arrow,tag=summon,tag=ticl4] store result entity @s Motion[0] double 0.001 run scoreboard players get @s posX
execute as @n[type=arrow,tag=summon,tag=ticl4] store result entity @s Motion[1] double 0.001 run scoreboard players get @s posY
execute as @n[type=arrow,tag=summon,tag=ticl4] store result entity @s Motion[2] double 0.001 run scoreboard players get @s posZ

#summon tag (-)
tag @n[type=arrow,tag=ticl4,tag=summon] remove summon
tag @n[type=marker,tag=ticl4_pos,tag=summon] remove summon

kill @e[type=marker,tag=ticl4_pos,tag=!summon]

#inground test func
schedule function props_myc:effection/common/ticl4/ticl4_inground_test 1t replace