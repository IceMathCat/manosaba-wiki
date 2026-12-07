#随机散布取样
$execute store result score @s apiProjectileDispersionSampleX run random value -$(regular_dispersion)..$(regular_dispersion)
$execute store result score @s apiProjectileDispersionSampleY run random value -$(regular_dispersion)..$(regular_dispersion)
$execute store result score @s apiProjectileDispersionSampleZ run random value -$(regular_dispersion)..$(regular_dispersion)

#传递动量参数
execute store result score @s apiProjectileMotionX run scoreboard players get @n[type=armor_stand,tag=projection_marker_pos] posX
execute store result score @s apiProjectileMotionY run scoreboard players get @n[type=armor_stand,tag=projection_marker_pos] posY
execute store result score @s apiProjectileMotionZ run scoreboard players get @n[type=armor_stand,tag=projection_marker_pos] posZ
#带入散布值
scoreboard players operation @s apiProjectileMotionX += @s apiProjectileDispersionSampleX
scoreboard players operation @s apiProjectileMotionY += @s apiProjectileDispersionSampleY
scoreboard players operation @s apiProjectileMotionZ += @s apiProjectileDispersionSampleZ
#修改动量
$execute store result entity @s Motion[0] double $(entity_initial_velocity) run scoreboard players get @s apiProjectileMotionX
$execute store result entity @s Motion[1] double $(entity_initial_velocity) run scoreboard players get @s apiProjectileMotionY
$execute store result entity @s Motion[2] double $(entity_initial_velocity) run scoreboard players get @s apiProjectileMotionZ
#修改状态
scoreboard players set @s apiProjectileStatus 2
