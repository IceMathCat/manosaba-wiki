##bossbar
#bossbar-name
execute if score manosaba:data executingT matches 600 run bossbar remove executing
execute if score manosaba:data executingT matches 600 run bossbar add executing [{text:"●",color:white,bold:true},{text:" 处刑 ",color:"#EA0103",bold:true},{text:" · ",color:"yellow",bold:true},{text:" 微波炉 ",color:"#f0dba4",bold:true},{text:"●",color:white,bold:true}]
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

#微波炉音效
execute if score manosaba:data executingT matches 500 run playsound minecraft:block.lever.click block @a -113.5 40.00 469.5 1 0.6 1
execute if score manosaba:data executingT matches 490 run playsound minecraft:block.lever.click block @a -113.5 40.00 469.5 1 0.6 1
execute if score manosaba:data executingT matches 480 run playsound minecraft:block.lever.click block @a -113.5 40.00 469.5 1 0.6 1
execute if score manosaba:data executingT matches 470 run playsound minecraft:block.lever.click block @a -113.5 40.00 469.5 1 0.6 1
execute if score manosaba:data executingT matches 460 run playsound minecraft:block.lever.click block @a -113.5 40.00 469.5 1 0.6 1
execute if score manosaba:data executingT matches 450 run playsound minecraft:block.lever.click block @a -113.5 40.00 469.5 1 0.6 1
execute if score manosaba:data executingT matches 440 run playsound minecraft:block.lever.click block @a -113.5 40.00 469.5 1 0.5 1
execute if score manosaba:data executingT matches 440 run playsound minecraft:block.piston.extend block @a -113.5 40.00 469.5 1 1.3 1
#关门点火
execute if score manosaba:data executingT matches 120..400 run playsound minecraft:block.beacon.activate block @a -113.5 40.00 469.5 0.3 0.7 0.3
execute if score manosaba:data executingT matches 120..400 run playsound minecraft:block.campfire.crackle block @a -113.5 40.00 469.5 0.5 1 0.5
execute if score manosaba:data executingT matches 120..400 run particle minecraft:smoke -113.5 34.00 469.5 1.5 1.2 2.2 0.1 10 normal

#切换阶段
execute if score manosaba:data executingT matches 400 run function manosaba:framework/tribunal/execution/anim/3/frames/ex3_activate_phase1
execute if score manosaba:data executingT matches 100 run function manosaba:framework/tribunal/execution/anim/3/frames/ex3_activate_phase2


#kill-dead
execute if score manosaba:data executingT matches 100 run scoreboard players add @a[scores={role=1,ready=1,dead=0}] dwitchProg 6
execute if score manosaba:data executingT matches 100 run kill @a[scores={ready=1,dead=0},tag=isExecuting]
execute if score manosaba:data executingT matches 70 run gamemode spectator @a[tag=isExecuting,scores={ready=1,dead=0}]
execute if score manosaba:data executingT matches 70 run scoreboard players set @a[tag=isExecuting,scores={ready=1,dead=0}] dead 1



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
execute if score manosaba:data executingT matches 1.. run schedule function manosaba:framework/tribunal/execution/anim/3/ex3_progress 1t