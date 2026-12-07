##bossbar
#bossbar-name
execute if score manosaba:data executingT matches 600 run bossbar remove executing
execute if score manosaba:data executingT matches 600 run bossbar add executing [{text:"●",color:white,bold:true},{text:" 处刑 ",color:"#EA0103",bold:true},{text:" · ",color:"yellow",bold:true},{text:" 断头台 ",color:"#BF2224",bold:true},{text:"●",color:white,bold:true}]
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

#闸刀落下
execute if score manosaba:data executingT matches 300 run effect give @a blindness 2 255 true
execute if score manosaba:data executingT matches 300 run function manosaba:framework/tribunal/execution/anim/1/frames/ex1_acted

#kill-dead
execute if score manosaba:data executingT matches 300 run kill @a[scores={ready=1,dead=0},tag=isExecuting]
execute if score manosaba:data executingT matches 299 run gamemode spectator @a[tag=isExecuting,scores={ready=1,dead=1}]
execute if score manosaba:data executingT matches 298 run tp @a[tag=isExecuting] -115.10 32.5 469.5 facing -112.90 32.5 469.5

#压力值
execute if score manosaba:data executingT matches 300 run scoreboard players add @a[scores={role=1,ready=1,dead=0}] dwitchProg 6

#attributes
execute if score manosaba:data executingT matches 300 as @a[scores={ready=1,dead=0},tag=isExecuting] run attribute @s movement_speed base set 0.1
execute if score manosaba:data executingT matches 300 as @a[scores={ready=1,dead=0},tag=isExecuting] run attribute @s jump_strength base set 0.42

#corpse tele
execute as @e[type=mannequin,tag=Execution] run tp @s -112.90 34 469.5 facing -114.5 34 469.5

#血效果

#优化版
execute if score manosaba:data executingT matches 220..300 run particle block{block_state: "minecraft:nether_wart_block"} -114 34.5 469 0.5 0.3 0.1 1 128

execute if score manosaba:data executingT matches 190..192 run particle block{block_state: "minecraft:nether_wart_block"} -114 34.5 469 0.5 0.3 0.1 1 100

execute if score manosaba:data executingT matches 170..172 run particle block{block_state: "minecraft:nether_wart_block"} -114 34.5 469 0.5 0.3 0.1 1 80

execute if score manosaba:data executingT matches 140..141 run particle block{block_state: "minecraft:nether_wart_block"} -114 34.5 469 0.5 0.3 0.1 1 64

execute if score manosaba:data executingT matches 100..101 run particle block{block_state: "minecraft:nether_wart_block"} -114 34.5 469 0.5 0.3 0.1 1 32



#旧版
#execute if score manosaba:data executingT matches 220..300 run setblock -114 34 469 minecraft:nether_wart_block
#execute if score manosaba:data executingT matches 220..300 run setblock -114 34 469 air destroy

#execute if score manosaba:data executingT matches 190..192 run setblock -114 34 469 minecraft:nether_wart_block
#execute if score manosaba:data executingT matches 190..192 run setblock -114 34 469 air destroy

#execute if score manosaba:data executingT matches 170..172 run setblock -114 34 469 minecraft:nether_wart_block
#execute if score manosaba:data executingT matches 170..172 run setblock -114 34 469 air destroy

#execute if score manosaba:data executingT matches 140..141 run setblock -114 34 469 minecraft:nether_wart_block
#execute if score manosaba:data executingT matches 140..141 run setblock -114 34 469 air destroy

#execute if score manosaba:data executingT matches 100..101 run setblock -114 34 469 minecraft:nether_wart_block
#execute if score manosaba:data executingT matches 100..101 run setblock -114 34 469 air destroy

#黑幕
execute if score manosaba:data executingT matches 80 run effect give @a darkness 5 255 true
execute if score manosaba:data executingT matches 60 run effect give @a blindness 5 255 true

#切换场景
execute if score manosaba:data executingT matches 40 run function manosaba:framework/tribunal/execution/anim/default/frames/default_11
execute if score manosaba:data executingT matches 40 run function manosaba:framework/tribunal/execution/anim/display_entity_clear
execute if score manosaba:data executingT matches 40 as @e[tag=Execution,type=mannequin] at @s run tp @s ~ ~-10 ~
execute if score manosaba:data executingT matches 40 run kill @e[tag=Execution,type=mannequin]
#stopsound
execute if score manosaba:data executingT matches 40 run stopsound @a voice manosaba:gear
#sound
execute if score manosaba:data executingT matches 40 as @a[scores={volume=3}] at @s run playsound manosaba:gear voice @s ~ ~ ~ 0.6
execute if score manosaba:data executingT matches 40 as @a[scores={volume=2}] at @s run playsound manosaba:gear voice @s ~ ~ ~ 0.4
execute if score manosaba:data executingT matches 40 as @a[scores={volume=1}] at @s run playsound manosaba:gear voice @s ~ ~ ~ 0.2


#自减
execute if score manosaba:data executingT matches 1.. run function manosaba:scoreboard/decrements/executing
#自调用
execute if score manosaba:data executingT matches 1.. run schedule function manosaba:framework/tribunal/execution/anim/1/ex1_progress 1t