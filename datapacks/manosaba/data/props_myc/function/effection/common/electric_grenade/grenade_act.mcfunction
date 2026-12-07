#advancement reset
advancement revoke @s only props_myc:electric_grenade

#生成位置标记
execute as @s at @s run summon armor_stand ^ ^ ^1 {Marker:1b,Invisible:1b,attributes:[{id:scale,base:0.001}],Tags:["electric_grenade","pos"],Silent:1b}
#存储标记位置坐标
execute at @s as @n[type=armor_stand,tag=electric_grenade,tag=pos] store result score @s posX run data get entity @s Pos[0] 1000
execute at @s as @n[type=armor_stand,tag=electric_grenade,tag=pos] store result score @s posY run data get entity @s Pos[1] 1000
execute at @s as @n[type=armor_stand,tag=electric_grenade,tag=pos] store result score @s posZ run data get entity @s Pos[2] 1000
#存储玩家初始位置坐标
execute as @s store result score @s posX run data get entity @s Pos[0] 1000
execute as @s store result score @s posY run data get entity @s Pos[1] 1000
execute as @s store result score @s posZ run data get entity @s Pos[2] 1000
#作差
execute as @s at @s run scoreboard players operation @n[type=armor_stand,tag=electric_grenade,tag=pos] posX -= @s posX
execute as @s at @s run scoreboard players operation @n[type=armor_stand,tag=electric_grenade,tag=pos] posY -= @s posY
execute as @s at @s run scoreboard players operation @n[type=armor_stand,tag=electric_grenade,tag=pos] posZ -= @s posZ
#生成子弹
execute as @s anchored eyes run summon item ^ ^ ^0.3 {PickupDelay:32767,Tags:["electric_grenade","pre"],Item:{id:heavy_core,components:{enchantment_glint_override:1b}}}
#score init
scoreboard players operation @n[type=item,tag=electric_grenade,tag=pre] electric_grenadeSound = @s electric_grenadeSound
scoreboard players operation @n[type=item,tag=electric_grenade,tag=pre] electric_grenadeSoundT = @s electric_grenadeSoundT
scoreboard players operation @n[type=item,tag=electric_grenade,tag=pre] electric_grenadeT = @s electric_grenadeT
#score reset
scoreboard players set @s electric_grenadeSound 0
scoreboard players set @s electric_grenadeSoundT 0
scoreboard players set @s electric_grenadeT 0
#test if 0
scoreboard players set @n[type=item,tag=electric_grenade,tag=pre,scores={electric_grenadeT=0}] electric_grenadeSound 10
scoreboard players set @n[type=item,tag=electric_grenade,tag=pre,scores={electric_grenadeT=0}] electric_grenadeSoundT 10
scoreboard players set @n[type=item,tag=electric_grenade,tag=pre,scores={electric_grenadeT=0}] electric_grenadeT 50
#team (color)
team join Corpse_discovered @n[type=item,tag=electric_grenade,tag=pre]
#修改子弹动量
execute at @s as @n[type=item,tag=electric_grenade,tag=pre] store result entity @s Motion[0] double 0.002 run scoreboard players get @n[type=armor_stand,tag=electric_grenade,tag=pos] posX
execute at @s as @n[type=item,tag=electric_grenade,tag=pre] store result entity @s Motion[1] double 0.002 run scoreboard players get @n[type=armor_stand,tag=electric_grenade,tag=pos] posY
execute at @s as @n[type=item,tag=electric_grenade,tag=pre] store result entity @s Motion[2] double 0.002 run scoreboard players get @n[type=armor_stand,tag=electric_grenade,tag=pos] posZ
#组件尾
execute at @s run tag @n[tag=electric_grenade,tag=pre] remove pre
execute at @s run kill @n[type=armor_stand,tag=electric_grenade,tag=pos]
#启用minus
function props_myc:effection/common/electric_grenade/grenade_minus
function props_myc:effection/common/electric_grenade/grenade_sound_minus
#声音
execute as @s at @s run playsound entity.witch.throw ambient @a ~ ~ ~ 1