
execute store result score @s posX run data get entity @s Pos[0] 10000
execute store result score @s posY run data get entity @s Pos[1] 10000
execute store result score @s posZ run data get entity @s Pos[2] 10000

execute at @s store result score @s posX run scoreboard players operation @s posX -= @p[tag=laser] posX
execute at @s store result score @s posY run scoreboard players operation @s posY -= @p[tag=laser] posY
execute at @s store result score @s posZ run scoreboard players operation @s posZ -= @p[tag=laser] posZ

$execute as @p[tag=laser] at @s anchored eyes run summon arrow ^ ^ ^ {LeftOwner:false,NoGravity:true,Invulnerable:true,Owner:$(UUID),life:1199,damage:0.01,Tags:[laser],Passengers:[{id:item_display,Tags:[laser_detect,uninitialized]}]}

#出发点坐标
execute at @s as @n[type=arrow,tag=laser] store result score @n[type=item_display,tag=uninitialized,tag=laser_detect] posX run data get entity @s Pos[0] 10000
execute at @s as @n[type=arrow,tag=laser] store result score @n[type=item_display,tag=uninitialized,tag=laser_detect] posY run data get entity @s Pos[1] 10000
execute at @s as @n[type=arrow,tag=laser] store result score @n[type=item_display,tag=uninitialized,tag=laser_detect] posZ run data get entity @s Pos[2] 10000

#单位向量
execute at @s run scoreboard players operation @n[type=item_display,tag=uninitialized,tag=laser_detect] general_compute = @s posX
execute at @s run tag @n[type=item_display,tag=uninitialized,tag=laser_detect] remove uninitialized
#速度赋予
execute at @s store result entity @n[type=arrow,tag=laser] Motion[0] double 0.001 run scoreboard players get @s posX
execute at @s store result entity @n[type=arrow,tag=laser] Motion[1] double 0.001 run scoreboard players get @s posY
execute at @s store result entity @n[type=arrow,tag=laser] Motion[2] double 0.001 run scoreboard players get @s posZ

execute as @s run summon item_display ~ ~ ~ {Tags:[laser],item:{id:acacia_chest_boat,components:{item_model:"manosaba:laser"}}}



kill @s
