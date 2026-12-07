#执行发射


#标记射手
tag @s add fear_shooter
#飞行逻辑
execute at @s run summon armor_stand ^ ^ ^1 {Marker:1b,Invisible:1b,attributes:[{id:scale,base:0.01f}],Tags:["fear_arrow","temp"],Silent:1b}
execute at @s as @n[type=armor_stand,tag=fear_arrow] store result score @s fear_x run data get entity @s Pos[0] 1000
execute at @s as @n[type=armor_stand,tag=fear_arrow] store result score @s fear_y run data get entity @s Pos[1] 1000
execute at @s as @n[type=armor_stand,tag=fear_arrow] store result score @s fear_z run data get entity @s Pos[2] 1000
execute as @s store result score @s fear_x run data get entity @s Pos[0] 1000
execute as @s store result score @s fear_y run data get entity @s Pos[1] 1000
execute as @s store result score @s fear_z run data get entity @s Pos[2] 1000
execute at @s run scoreboard players operation @n[type=armor_stand,tag=fear_arrow] fear_x -= @s fear_x
execute at @s run scoreboard players operation @n[type=armor_stand,tag=fear_arrow] fear_y -= @s fear_y
execute at @s run scoreboard players operation @n[type=armor_stand,tag=fear_arrow] fear_z -= @s fear_z
#召唤恐惧箭矢
execute at @s anchored eyes run summon arrow ^ ^ ^2 {Tags:["fear_carrier"],Motion:[0.0,0.0,0.0],damage:1,item:{id:"minecraft:arrow",count:1,components:{"minecraft:custom_data":{"fear":1}}}}
#应用动量
execute as @e[type=arrow,tag=fear_carrier,sort=nearest,limit=1] store result entity @s Motion[0] double 0.002 run scoreboard players get @n[type=armor_stand,tag=fear_arrow] fear_x
execute as @e[type=arrow,tag=fear_carrier,sort=nearest,limit=1] store result entity @s Motion[1] double 0.002 run scoreboard players get @n[type=armor_stand,tag=fear_arrow] fear_y
execute as @e[type=arrow,tag=fear_carrier,sort=nearest,limit=1] store result entity @s Motion[2] double 0.002 run scoreboard players get @n[type=armor_stand,tag=fear_arrow] fear_z
#飞行粒子
schedule function props_mtiao:effection/dart/fear/arrow_fly 1t
#召唤面朝盔甲架
execute at @s run summon armor_stand ^ ^ ^50 {Marker:1b,Invisible:1b,attributes:[{id:scale,base:0.01f}],Tags:["fear_stand","temp"],Silent:1b}
#清除参照
kill @e[type=armor_stand,tag=fear_arrow]
#撤销进度
advancement revoke @a[tag=fear_shooter] only props_mtiao:fear_shooter
#未命中检测
schedule function props_mtiao:effection/dart/fear/fear_check 1s
#线索替换
schedule function props_mtiao:effection/dart/fear/clue_replace 1t







