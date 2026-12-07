#召唤药水

#撤销进度
advancement revoke @s only props_songbing:sucker
#音效
playsound entity.chicken.egg master @s
#给予使用者tag
tag @s add suckerthrow
#面前生成参照
execute at @s run summon armor_stand ^ ^ ^1 {Marker:1b,Invisible:1b,attributes:[{id:scale,base:0.01f}],Tags:["sucker","temp"],Silent:1b}
#储存参照坐标
execute at @s as @n[type=armor_stand,tag=sucker] store result score @s suc_x run data get entity @s Pos[0] 1000
execute at @s as @n[type=armor_stand,tag=sucker] store result score @s suc_y run data get entity @s Pos[1] 1000
execute at @s as @n[type=armor_stand,tag=sucker] store result score @s suc_z run data get entity @s Pos[2] 1000
#储存玩家坐标
execute as @s store result score @s suc_x run data get entity @s Pos[0] 1000
execute as @s store result score @s suc_y run data get entity @s Pos[1] 1000
execute as @s store result score @s suc_z run data get entity @s Pos[2] 1000
#差值
execute at @s run scoreboard players operation @n[type=armor_stand,tag=sucker] suc_x -= @s suc_x

execute at @s run scoreboard players operation @n[type=armor_stand,tag=sucker] suc_y -= @s suc_y

execute at @s run scoreboard players operation @n[type=armor_stand,tag=sucker] suc_z -= @s suc_z
#召唤雪球
execute at @s anchored eyes run summon armor_stand ^ ^ ^0.5 {Silent:1b,Invisible:1b,attributes:[{id:scale,base:0.01f}],NoGravity:0b,Tags:["sucker_carrier"],Passengers:[{id:"minecraft:snowball",LeftOwner:0b,Item:{id:"minecraft:copper_nugget",components:{item_model:"manosaba:sucker",enchantment_glint_override:1b}}}]}
#应用动量
execute as @e[type=armor_stand,tag=sucker_carrier,sort=nearest,limit=1] store result entity @s Motion[0] double 0.002 run scoreboard players get @n[type=armor_stand,tag=sucker] suc_x
execute as @e[type=armor_stand,tag=sucker_carrier,sort=nearest,limit=1] store result entity @s Motion[1] double 0.002 run scoreboard players get @n[type=armor_stand,tag=sucker] suc_y
execute as @e[type=armor_stand,tag=sucker_carrier,sort=nearest,limit=1] store result entity @s Motion[2] double 0.002 run scoreboard players get @n[type=armor_stand,tag=sucker] suc_z
#清除参照
kill @e[type=armor_stand,tag=sucker]
#调用自循环
execute if entity @e[type=armor_stand,tag=sucker_carrier] run schedule function props_songbing:effection/sucker/onground 1t