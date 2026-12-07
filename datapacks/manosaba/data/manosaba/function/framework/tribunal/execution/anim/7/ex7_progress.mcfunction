##bossbar
#bossbar-name
execute if score manosaba:data executingT matches 600 run bossbar remove executing
execute if score manosaba:data executingT matches 600 run bossbar add executing [{text:"●",color:white,bold:true},{text:" 处刑 ",color:"#EA0103",bold:true},{text:" · ",color:"yellow",bold:true},{text:" 离心机 ",color:"#222835",bold:true},{text:"●",color:white,bold:true}]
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

#旋转
execute if score manosaba:data executingT matches 100..500 run playsound minecraft:item.elytra.flying block @a -113.5 36 469.5 0.1 0 0.1
execute if score manosaba:data executingT matches 481..500 run function manosaba:framework/tribunal/execution/anim/7/ex7_rotate {angular_speed:1}
execute if score manosaba:data executingT matches 461..480 run function manosaba:framework/tribunal/execution/anim/7/ex7_rotate {angular_speed:2}
execute if score manosaba:data executingT matches 441..460 run function manosaba:framework/tribunal/execution/anim/7/ex7_rotate {angular_speed:4}
execute if score manosaba:data executingT matches 401..440 run function manosaba:framework/tribunal/execution/anim/7/ex7_rotate {angular_speed:8}
execute if score manosaba:data executingT matches 351..400 run function manosaba:framework/tribunal/execution/anim/7/ex7_rotate {angular_speed:16}
execute if score manosaba:data executingT matches 301..350 run function manosaba:framework/tribunal/execution/anim/7/ex7_rotate {angular_speed:32}
execute if score manosaba:data executingT matches 201..300 run function manosaba:framework/tribunal/execution/anim/7/ex7_rotate {angular_speed:48}
execute if score manosaba:data executingT matches 151..200 run function manosaba:framework/tribunal/execution/anim/7/ex7_rotate {angular_speed:4}
execute if score manosaba:data executingT matches 120..150 run function manosaba:framework/tribunal/execution/anim/7/ex7_rotate {angular_speed:2}
execute if score manosaba:data executingT matches 40..120 run function manosaba:framework/tribunal/execution/anim/7/ex7_rotate {angular_speed:1}
#旋转粒子
execute if score manosaba:data executingT matches 251..350 as @a[scores={ready=1,dead=0},tag=isExecuting] at @s run particle crimson_spore ~ ~ ~ 0.4 0.4 0.4 1 30 normal
execute if score manosaba:data executingT matches 251..350 as @a[scores={ready=1,dead=0},tag=isExecuting] at @s run particle item{item:{id:nether_wart_block}} ~ ~1 ~ 0.4 0.4 0.4 0.1 30 normal
execute if score manosaba:data executingT matches 201..250 as @a[scores={ready=1,dead=0},tag=isExecuting] at @s run particle crimson_spore ~ ~ ~ 0.4 0.4 0.4 1 100 normal
execute if score manosaba:data executingT matches 201..250 as @a[scores={ready=1,dead=0},tag=isExecuting] at @s run particle item{item:{id:nether_wart_block}} ~ ~1 ~ 0.4 0.4 0.4 0.1 100 normal
execute if score manosaba:data executingT matches 200..400 run particle minecraft:large_smoke -113.5 34.0 469.5 0.5 0.5 0.5 0.1 5 normal

#切换阶段
execute if score manosaba:data executingT matches 200 run function manosaba:framework/tribunal/execution/anim/7/frames/ex7_corpse

#kill-dead
execute if score manosaba:data executingT matches 200 run scoreboard players add @a[scores={role=1,ready=1,dead=0}] dwitchProg 7
execute if score manosaba:data executingT matches 200 run kill @a[scores={ready=1,dead=0},tag=isExecuting]
execute if score manosaba:data executingT matches 200 run gamemode spectator @a[tag=isExecuting,scores={ready=1,dead=0}]
execute if score manosaba:data executingT matches 200 run scoreboard players set @a[tag=isExecuting,scores={ready=1,dead=0}] dead 1



#黑幕
execute if score manosaba:data executingT matches 200 run effect give @a darkness 2 255 true
execute if score manosaba:data executingT matches 200 run effect give @a blindness 2 255 true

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
execute if score manosaba:data executingT matches 1.. run schedule function manosaba:framework/tribunal/execution/anim/7/ex7_progress 1t