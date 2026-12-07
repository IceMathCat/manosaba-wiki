##bossbar
#bossbar-name
execute if score manosaba:data executingT matches 600 run bossbar remove executing
execute if score manosaba:data executingT matches 600 run bossbar add executing [{text:"●",color:white,bold:true},{text:" 处刑 ",color:"#EA0103",bold:true},{text:" · ",color:"yellow",bold:true},{text:" 动力锟压机 ",color:"#727272",bold:true},{text:"●",color:white,bold:true}]
execute if score manosaba:data executingT matches 600 run bossbar set executing players @a
execute if score manosaba:data executingT matches 600 run bossbar set minecraft:executing max 600
execute if score manosaba:data executingT matches 600 run bossbar set minecraft:executing style notched_12
#bossbar-visible
execute if score manosaba:data executingT matches 600 run bossbar set executing players @a
execute if score manosaba:data executingT matches 600 run bossbar set executing visible true
#bossbar-invisible
execute if score manosaba:data executingT matches 1 run bossbar set executing visible false
#bossbar-value-mapping
execute store result bossbar executing value run scoreboard players get manosaba:data executingT
#bossbar-color
execute if score manosaba:data executingT matches 599 run bossbar set executing color green
execute if score manosaba:data executingT matches 399 run bossbar set executing color yellow
execute if score manosaba:data executingT matches 199 run bossbar set executing color red

#铁砧头
execute if score manosaba:data executingT matches 500 run playsound manosaba:gear player @a -113.5 33 469.5 1 0
execute if score manosaba:data executingT matches 470 run fill -113 35 468 -115 35 470 minecraft:barrier
execute if score manosaba:data executingT matches 270 run fill -113 34 468 -115 34 470 minecraft:barrier
execute if score manosaba:data executingT matches 101..500 as @e[tag=ex6_anvil_head,type=block_display] at @s run tp @s ~ ~-0.0075 ~
execute if score manosaba:data executingT matches 380 run playsound manosaba:gear player @a -113.5 33 469.5 1 0
execute if score manosaba:data executingT matches 260 run playsound manosaba:gear player @a -113.5 33 469.5 1 0
execute if score manosaba:data executingT matches 140 run playsound manosaba:gear player @a -113.5 33 469.5 1 0

execute if score manosaba:data executingT matches 40..100 as @e[tag=ex6_anvil_head,type=block_display] at @s run tp @s ~ ~0.0075 ~
execute if score manosaba:data executingT matches 180 run playsound minecraft:entity.turtle.egg_crack player @a -113.5 33 469.5 1 1
execute if score manosaba:data executingT matches 180 as @a[scores={ready=1,dead=0},tag=isExecuting] run damage @s 0.01 minecraft:player_attack
execute if score manosaba:data executingT matches 180 run scoreboard players add @a[scores={role=1,ready=1,dead=0}] dwitchProg 1

execute if score manosaba:data executingT matches 170 run playsound minecraft:entity.turtle.egg_crack player @a -113.5 33 469.5 1 0.9
execute if score manosaba:data executingT matches 170 as @a[scores={ready=1,dead=0},tag=isExecuting] run damage @s 0.01 minecraft:player_attack
execute if score manosaba:data executingT matches 170 run scoreboard players add @a[scores={role=1,ready=1,dead=0}] dwitchProg 1

execute if score manosaba:data executingT matches 150 run playsound minecraft:entity.turtle.egg_crack player @a -113.5 33 469.5 1 0.8
execute if score manosaba:data executingT matches 150 as @a[scores={ready=1,dead=0},tag=isExecuting] run damage @s 0.01 minecraft:player_attack
execute if score manosaba:data executingT matches 150 run scoreboard players add @a[scores={role=1,ready=1,dead=0}] dwitchProg 1

execute if score manosaba:data executingT matches 140 run playsound minecraft:entity.turtle.egg_crack player @a -113.5 33 469.5 1 0.7
execute if score manosaba:data executingT matches 140 as @a[scores={ready=1,dead=0},tag=isExecuting] run damage @s 0.01 minecraft:player_attack
execute if score manosaba:data executingT matches 140 run scoreboard players add @a[scores={role=1,ready=1,dead=0}] dwitchProg 1

execute if score manosaba:data executingT matches 135 run playsound minecraft:entity.turtle.egg_crack player @a -113.5 33 469.5 1 0.6
execute if score manosaba:data executingT matches 135 as @a[scores={ready=1,dead=0},tag=isExecuting] run damage @s 0.01 minecraft:player_attack
execute if score manosaba:data executingT matches 135 run scoreboard players add @a[scores={role=1,ready=1,dead=0}] dwitchProg 1

execute if score manosaba:data executingT matches 130 run playsound minecraft:entity.turtle.egg_crack player @a -113.5 33 469.5 1 0.5
execute if score manosaba:data executingT matches 130 as @a[scores={ready=1,dead=0},tag=isExecuting] run damage @s 0.01 minecraft:player_attack
execute if score manosaba:data executingT matches 130 run scoreboard players add @a[scores={role=1,ready=1,dead=0}] dwitchProg 1

execute if score manosaba:data executingT matches 120 run playsound minecraft:entity.turtle.egg_crack player @a -113.5 33 469.5 1 0.5
execute if score manosaba:data executingT matches 120 as @a[scores={ready=1,dead=0},tag=isExecuting] run damage @s 0.01 minecraft:player_attack
execute if score manosaba:data executingT matches 120 run scoreboard players add @a[scores={role=1,ready=1,dead=0}] dwitchProg 1

#切换阶段
execute if score manosaba:data executingT matches 100 run function manosaba:framework/tribunal/execution/anim/6/frames/ex6_corpse

#kill-dead
execute if score manosaba:data executingT matches 100 run scoreboard players add @a[scores={role=1,ready=1,dead=0}] dwitchProg 1
execute if score manosaba:data executingT matches 100 run particle dust_color_transition{from_color:[0.64,0.0,0.0],to_color:[0.3,0.0,0.0],scale:2} -114.5 33 469.5 1 0.2 1 20 50 normal
execute if score manosaba:data executingT matches 100 run summon area_effect_cloud -114.5 33 469.5 {Radius:3.5,RadiusPerTick:0.02,Duration:60,custom_particle:{type:item,item:nether_wart_block}}
execute if score manosaba:data executingT matches 100 run kill @a[scores={ready=1,dead=0},tag=isExecuting]
execute if score manosaba:data executingT matches 100 run gamemode spectator @a[tag=isExecuting,scores={ready=1,dead=0}]
execute if score manosaba:data executingT matches 100 run scoreboard players set @a[tag=isExecuting,scores={ready=1,dead=0}] dead 1



#黑幕
execute if score manosaba:data executingT matches 80 run effect give @a darkness 5 255 true
execute if score manosaba:data executingT matches 60 run effect give @a blindness 5 255 true

#切换场景
execute if score manosaba:data executingT matches 40 run function manosaba:framework/tribunal/execution/anim/default/frames/default_11
execute if score manosaba:data executingT matches 40 run kill @e[tag=ex_equip]
execute if score manosaba:data executingT matches 40 as @e[tag=Execution,type=mannequin] at @s run tp @s ~ ~-10 ~
execute if score manosaba:data executingT matches 40 run kill @e[tag=Execution,type=mannequin]
#stopsound
execute if score manosaba:data executingT matches 40 run stopsound @a voice manosaba:gear
#sound
execute if score manosaba:data executingT matches 40 as @a[scores={volume=3}] at @s run playsound manosaba:gear voice @s ~ ~ ~ 0.6
execute if score manosaba:data executingT matches 40 as @a[scores={volume=2}] at @s run playsound manosaba:gear voice @s ~ ~ ~ 0.4
execute if score manosaba:data executingT matches 40 as @a[scores={volume=1}] at @s run playsound manosaba:gear voice @s ~ ~ ~ 0.2


#自减
execute if score manosaba:data executingT matches 1.. run schedule function manosaba:scoreboard/decrements/executing 1t
#自调用
execute if score manosaba:data executingT matches 1.. run schedule function manosaba:framework/tribunal/execution/anim/6/ex6_progress 1t