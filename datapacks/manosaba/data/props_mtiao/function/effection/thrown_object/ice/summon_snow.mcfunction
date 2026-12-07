#召唤药水

#撤销进度
advancement revoke @s only props_mtiao:bottled_ice
#音效
playsound entity.witch.throw master @s
#面前生成参照
execute at @s run summon armor_stand ^ ^ ^1 {Marker:1b,Invisible:1b,attributes:[{id:scale,base:0.01f}],Tags:["potion_marker","temp"],Silent:1b}
#储存参照坐标
execute at @s as @n[type=armor_stand,tag=potion_marker] store result score @s dir_x run data get entity @s Pos[0] 1000
execute at @s as @n[type=armor_stand,tag=potion_marker] store result score @s dir_y run data get entity @s Pos[1] 1000
execute at @s as @n[type=armor_stand,tag=potion_marker] store result score @s dir_z run data get entity @s Pos[2] 1000
#储存玩家坐标
execute as @s store result score @s dir_x run data get entity @s Pos[0] 1000
execute as @s store result score @s dir_y run data get entity @s Pos[1] 1000
execute as @s store result score @s dir_z run data get entity @s Pos[2] 1000
#差值
execute at @s run scoreboard players operation @n[type=armor_stand,tag=potion_marker] dir_x -= @s dir_x

execute at @s run scoreboard players operation @n[type=armor_stand,tag=potion_marker] dir_y -= @s dir_y

execute at @s run scoreboard players operation @n[type=armor_stand,tag=potion_marker] dir_z -= @s dir_z
#召唤雪球
execute at @s anchored eyes run summon armor_stand ^ ^ ^0.5 {Silent:1b,Invisible:1b,attributes:[{id:scale,base:0.01f}],NoGravity:0b,Tags:["frozen_carrier"],Passengers:[{id:"minecraft:snowball",LeftOwner:0b,Item:{id:"minecraft:splash_potion",components:{potion_contents:{custom_color:13101055},enchantment_glint_override:1b}}}]}
#应用动量
execute as @e[type=armor_stand,tag=frozen_carrier,sort=nearest,limit=1] store result entity @s Motion[0] double 0.002 run scoreboard players get @n[type=armor_stand,tag=potion_marker] dir_x
execute as @e[type=armor_stand,tag=frozen_carrier,sort=nearest,limit=1] store result entity @s Motion[1] double 0.002 run scoreboard players get @n[type=armor_stand,tag=potion_marker] dir_y
execute as @e[type=armor_stand,tag=frozen_carrier,sort=nearest,limit=1] store result entity @s Motion[2] double 0.002 run scoreboard players get @n[type=armor_stand,tag=potion_marker] dir_z
#清除参照
kill @e[type=armor_stand,tag=potion_marker]
#调用自循环
execute if entity @e[type=armor_stand,tag=frozen_carrier] run schedule function props_mtiao:effection/thrown_object/ice/circle 1t