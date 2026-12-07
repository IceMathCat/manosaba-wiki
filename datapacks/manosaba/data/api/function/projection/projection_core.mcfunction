##接收参数

#生成位置标记
execute as @s at @s run summon armor_stand ^ ^ ^1 {Marker:1b,Invisible:1b,attributes:[{id:scale,base:0.001}],Tags:["projection_marker_pos"],Silent:true}
#存储标记位置坐标
execute at @s as @n[type=armor_stand,tag=projection_marker_pos] store result score @s posX run data get entity @s Pos[0] 1000
execute at @s as @n[type=armor_stand,tag=projection_marker_pos] store result score @s posY run data get entity @s Pos[1] 1000
execute at @s as @n[type=armor_stand,tag=projection_marker_pos] store result score @s posZ run data get entity @s Pos[2] 1000
#存储玩家初始位置坐标
execute as @s store result score @s posX run data get entity @s Pos[0] 1000
execute as @s store result score @s posY run data get entity @s Pos[1] 1000
execute as @s store result score @s posZ run data get entity @s Pos[2] 1000
#作差
execute as @s at @s run scoreboard players operation @n[type=armor_stand,tag=projection_marker_pos] posX -= @s posX
execute as @s at @s run scoreboard players operation @n[type=armor_stand,tag=projection_marker_pos] posY -= @s posY
execute as @s at @s run scoreboard players operation @n[type=armor_stand,tag=projection_marker_pos] posZ -= @s posZ
#生成子弹
$execute as @s at @s run function api:projection/projectile_spawn {entity_type:$(entity_type),entity_initial_displacement:$(entity_initial_displacement),entity_nbt:$(entity_nbt),entity_number:$(entity_number)}
#修改子弹动量
$execute at @s as @e[type=$(entity_type),scores={apiProjectileStatus=1},sort=nearest,limit=$(entity_number)] run function api:projection/projectile_motion_modify {entity_initial_velocity:$(entity_initial_velocity),regular_dispersion:$(regular_dispersion)}
#删除标记
execute at @s run kill @n[type=armor_stand,tag=projection_marker_pos]



return 1



##使用指南
#entity_type为实体类型
#entity_nbt为实体nbt
#entity_initial_velocity为实体初速度（单位为1e3 m/tick，不要超过10m/tick）
#entity_initial_displacement为实体初始位移（即实体被召唤的位置，单位为1m，不宜过大）
#entity_number为实体数量（不宜过大，不然会很卡）
#regular_dispersion为实体弹道散布（单位为1e-3 m/tick，不宜过大）
##调用示例：

function api:projection/projection_core {\
            entity_type:pig,\
            entity_nbt:{CustomName:[m_tiao],CustomNameVisible:1b},\
            entity_initial_velocity:0.003,\
            entity_initial_displacement:5,\
            entity_number:10,\
            regular_dispersion:300,\
            }
