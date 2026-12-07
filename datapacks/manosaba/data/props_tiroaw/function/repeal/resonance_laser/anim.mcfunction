#say anim

execute store result score laser_midpoint posX run data get entity @s Pos[0] 10000
execute store result score laser_midpoint posY run data get entity @s Pos[1] 10000
execute store result score laser_midpoint posZ run data get entity @s Pos[2] 10000

scoreboard players remove laser_midpoint posY 5000

##中点坐标计算
scoreboard players operation laser_midpoint posX += @s posX
scoreboard players operation laser_midpoint posY += @s posY
scoreboard players operation laser_midpoint posZ += @s posZ

scoreboard players set laser_midpoint general_compute 2

##长度计算
execute store result score laser_length posX run data get entity @s Pos[0] 10000
scoreboard players operation laser_length posX -= @s posX

scoreboard players set laser_length general_compute 1000
scoreboard players operation laser_length posX *= laser_length general_compute

##位置及长度变更
execute store result storage props_tiroaw:data posX double 0.0001 run scoreboard players operation laser_midpoint posX /= laser_midpoint general_compute
execute store result storage props_tiroaw:data posY double 0.0001 run scoreboard players operation laser_midpoint posY /= laser_midpoint general_compute
execute store result storage props_tiroaw:data posZ double 0.0001 run scoreboard players operation laser_midpoint posZ /= laser_midpoint general_compute

execute store result storage props_tiroaw:data r_posX double 0.0001 run scoreboard players get @s posX
execute store result storage props_tiroaw:data r_posY double 0.0001 run scoreboard players get @s posY
execute store result storage props_tiroaw:data r_posZ double 0.0001 run scoreboard players get @s posZ

execute store result storage props_tiroaw:data length double 0.002 run scoreboard players operation laser_length posX /= @s general_compute

execute as @n[type=item_display,tag=laser] run function props_tiroaw:effection/resonance_laser/anim_tp with storage props_tiroaw:data