##bossbar
#bossbar-name
execute if score manosaba:data executingT matches 600 run bossbar remove executing
execute if score manosaba:data executingT matches 600 run bossbar add executing [{text:"●",color:white,bold:true},{text:" 处刑 ",color:"#EA0103",bold:true},{text:" · ",color:"yellow",bold:true},{text:" 实验性疗法 ",color:"#047000",bold:true},{text:"●",color:white,bold:true}]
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

#启动装置
execute if score manosaba:data executingT matches 500 run playsound minecraft:block.vault.activate block @a -114.5 38 469.5 1 0 1
execute if score manosaba:data executingT matches 480 run playsound minecraft:block.vault.break block @a -114.5 38 469.5 0.5 1 0.5
execute if score manosaba:data executingT matches 160..500 run playsound minecraft:block.beehive.work block @a -114.5 38 469.5 1 0 1
execute if score manosaba:data executingT matches 160..480 run effect give @a[scores={ready=1,dead=0},tag=isExecuting] minecraft:oozing 2 0 false
#过载
execute if score manosaba:data executingT matches 420 run playsound minecraft:block.vault.break block @a -114.5 38 469.5 0.5 0 0.5
execute if score manosaba:data executingT matches 40..420 run particle minecraft:campfire_cosy_smoke -116.5 36.5 475.5 0 2 0 0.05 0 normal
execute if score manosaba:data executingT matches 400 run playsound minecraft:block.vault.break block @a -114.5 37.5 469.5 0.5 0 0.5
execute if score manosaba:data executingT matches 40..400 run particle minecraft:campfire_cosy_smoke -107.5 44 465.5 0 2 0 0.05 0 normal
execute if score manosaba:data executingT matches 360 run playsound minecraft:block.vault.break block @a -114.5 38 469.5 0.5 0 0.5
execute if score manosaba:data executingT matches 40..340 run particle minecraft:campfire_cosy_smoke -116.5 33.5 467.5 0 2 0 0.05 0 normal
execute if score manosaba:data executingT matches 40..340 run particle minecraft:campfire_cosy_smoke -116.5 33.5 471.5 0 2 0 0.05 0 normal
execute if score manosaba:data executingT matches 240 run playsound minecraft:entity.generic.explode block @a -114.5 38 469.5 0.5 0 0.5
execute if score manosaba:data executingT matches 40..240 run particle minecraft:campfire_cosy_smoke -110.5 41 472.5 0 2 0 0.05 0 normal
execute if score manosaba:data executingT matches 40..240 run particle minecraft:campfire_cosy_smoke -109.5 39 465.5 0 2 0 0.05 0 normal

execute if score manosaba:data executingT matches 241..340 as @a[scores={ready=1,dead=0},tag=isExecuting] at @s run tp @s ~ ~ ~ ~5 ~
execute if score manosaba:data executingT matches 160..240 as @a[scores={ready=1,dead=0},tag=isExecuting] at @s run tp @s ~ ~ ~ ~10 ~



#切换阶段
execute if score manosaba:data executingT matches 360 run function manosaba:framework/tribunal/execution/anim/5/frames/ex5_overload_phase1

#kill-dead
execute if score manosaba:data executingT matches 16 run scoreboard players add @a[scores={role=1,ready=1,dead=0}] dwitchProg 6
execute if score manosaba:data executingT matches 160 run particle crimson_spore -114.5 36 469.5 1 1 1 1 200 normal
execute if score manosaba:data executingT matches 160 run particle dust_color_transition{from_color:[0.64,0.0,0.0],to_color:[0.3,0.0,0.0],scale:2} -114.5 36 469.5 1 1 1 20 50 normal
execute if score manosaba:data executingT matches 160 run summon area_effect_cloud -114.5 34 469.5 {Radius:3,RadiusPerTick:0.02,Duration:120,custom_particle:{type:item,item:slime_ball}}
execute if score manosaba:data executingT matches 160 run summon slime -114.5 34 469.5 {Tags:["Execution"]}
execute if score manosaba:data executingT matches 160 run particle crit -114.5 36 469.5 1 1 1 1 50 normal
execute if score manosaba:data executingT matches 160 run particle explosion -114.5 36 469.5 1 1 1 1 3 normal
execute if score manosaba:data executingT matches 160 run playsound minecraft:entity.generic.splash block @a -114.5 38 469.5 1 0
execute if score manosaba:data executingT matches 160 run playsound minecraft:entity.generic.explode block @a -114.5 38 469.5 1 1.3
execute if score manosaba:data executingT matches 160 run gamemode spectator @a[tag=isExecuting,scores={ready=1,dead=0}]
execute if score manosaba:data executingT matches 160 run scoreboard players set @a[tag=isExecuting,scores={ready=1,dead=0}] dead 1



#黑幕
execute if score manosaba:data executingT matches 80 run effect give @a darkness 5 255 true
execute if score manosaba:data executingT matches 60 run effect give @a blindness 5 255 true

#切换场景
execute if score manosaba:data executingT matches 40 run function manosaba:framework/tribunal/execution/anim/default/frames/default_11
execute if score manosaba:data executingT matches 40 run kill @e[tag=ex_equip]
execute if score manosaba:data executingT matches 40 as @e[tag=Execution,type=mannequin] at @s run tp @s ~ ~-10 ~
execute if score manosaba:data executingT matches 40 run kill @e[tag=Execution,type=mannequin]
execute if score manosaba:data executingT matches 40 run kill @e[tag=Execution,type=slime]
#stopsound
execute if score manosaba:data executingT matches 40 run stopsound @a voice manosaba:gear
#sound
execute if score manosaba:data executingT matches 40 as @a[scores={volume=3}] at @s run playsound manosaba:gear voice @s ~ ~ ~ 0.6
execute if score manosaba:data executingT matches 40 as @a[scores={volume=2}] at @s run playsound manosaba:gear voice @s ~ ~ ~ 0.4
execute if score manosaba:data executingT matches 40 as @a[scores={volume=1}] at @s run playsound manosaba:gear voice @s ~ ~ ~ 0.2


#自减
execute if score manosaba:data executingT matches 1.. run schedule function manosaba:scoreboard/decrements/executing 1t
#自调用
execute if score manosaba:data executingT matches 1.. run schedule function manosaba:framework/tribunal/execution/anim/5/ex5_progress 1t