##bossbar
#bossbar-name
execute if score manosaba:data executingT matches 600 run bossbar remove executing
execute if score manosaba:data executingT matches 600 run bossbar add executing [{text:"●",color:white,bold:true},{text:" 处刑 ",color:"#EA0103",bold:true},{text:" · ",color:"yellow",bold:true},{text:" 超级雪球发射器 ",color:"#bfd3ff",bold:true},{text:"●",color:white,bold:true}]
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
#玩家生命恢复
#execute if score manosaba:data executingT matches 600 run effect give @a[scores={ready=1,dead=0},tag=isExecuting] regeneration 20 2 true
#清除实体
execute if score manosaba:data executingT matches 600 positioned -113.5 200 469.5 run kill @e[type=snowball,tag=ex8_projectile,distance=0..300]
execute if score manosaba:data executingT matches 600 positioned -113.5 200 469.5 run kill @e[type=fireball,tag=ex8_projectile,distance=0..300]
execute if score manosaba:data executingT matches 600 positioned -113.5 200 469.5 run kill @e[type=small_fireball,tag=ex8_projectile,distance=0..300]
#召唤雪傀儡
execute if score manosaba:data executingT matches 540 run summon snow_golem -113.5 32 475.5 {Tags:["Execution"]}
execute if score manosaba:data executingT matches 540 run playsound minecraft:block.dispenser.dispense block @a -113.5 35 469.5 1 1
execute if score manosaba:data executingT matches 540 run summon snow_golem -113.5 32 463.5 {Tags:["Execution"]}
#启动一阶段
execute if score manosaba:data executingT matches 500 run playsound minecraft:block.beacon.power_select block @a -113.5 35 469.5 0.6 0
execute if score manosaba:data executingT matches 40..480 run playsound minecraft:block.beacon.activate block @a -113.5 35 469.5 0.3 1
execute if score manosaba:data executingT matches 40..470 run playsound minecraft:block.dispenser.launch block @a -113.5 35 469.5 0.3 0.8
execute if score manosaba:data executingT matches 361..470 run summon minecraft:snowball -113.5 200 469.5 {Tags:["ex8_projectile"]}
#启动二阶段
execute if score manosaba:data executingT matches 420 run playsound minecraft:block.note_block.bit block @a -113.5 35 469.5 1 0
execute if score manosaba:data executingT matches 400 run playsound minecraft:block.note_block.bit block @a -113.5 35 469.5 1 0
execute if score manosaba:data executingT matches 380 run playsound minecraft:block.note_block.bit block @a -113.5 35 469.5 1 0
execute if score manosaba:data executingT matches 360 run playsound minecraft:block.note_block.bit block @a -113.5 35 469.5 1 1
execute if score manosaba:data executingT matches 40..360 run playsound minecraft:item.firecharge.use block @a -113.5 35 469.5 1 0.3
execute if score manosaba:data executingT matches 201..360 run summon minecraft:small_fireball -113.5 200 469.5 {Tags:["ex8_projectile"]}
#启动三阶段
execute if score manosaba:data executingT matches 260 run playsound minecraft:block.note_block.bit block @a -113.5 35 469.5 1 1
execute if score manosaba:data executingT matches 240 run playsound minecraft:block.note_block.bit block @a -113.5 35 469.5 1 1
execute if score manosaba:data executingT matches 220 run playsound minecraft:block.note_block.bit block @a -113.5 35 469.5 1 1
execute if score manosaba:data executingT matches 200 run playsound minecraft:block.note_block.bit block @a -113.5 35 469.5 1 2
execute if score manosaba:data executingT matches 100..200 run summon minecraft:fireball -113.5 200 469.5 {Tags:["ex8_projectile"]}

#切换阶段
execute if score manosaba:data executingT matches 101..500 if entity @a[scores={ready=1,dead=1},tag=isExecuting] run function manosaba:framework/tribunal/execution/anim/8/frames/ex8_corpse
execute if score manosaba:data executingT matches 101..500 if entity @a[scores={ready=1,dead=1},tag=isExecuting] run scoreboard players set manosaba:data executingT 80
execute if score manosaba:data executingT matches 101..500 if entity @a[scores={ready=1,dead=1},tag=isExecuting] run scoreboard players set manosaba:data executeT 16
execute if score manosaba:data executingT matches 100 run function manosaba:framework/tribunal/execution/anim/8/frames/ex8_corpse

#kill-dead
execute if score manosaba:data executingT matches 100 run scoreboard players add @a[scores={role=1,ready=1,dead=0}] dwitchProg 6
execute if score manosaba:data executingT matches 100 run kill @a[scores={ready=1,dead=0},tag=isExecuting]
execute if score manosaba:data executingT matches 100 run gamemode spectator @a[tag=isExecuting,scores={ready=1,dead=0}]
execute if score manosaba:data executingT matches 100 run scoreboard players set @a[tag=isExecuting,scores={ready=1,dead=0}] dead 1



#黑幕
execute if score manosaba:data executingT matches 60 run effect give @a darkness 3 255 true
execute if score manosaba:data executingT matches 60 run effect give @a blindness 3 255 true

#切换场景
execute if score manosaba:data executingT matches 40 run function manosaba:framework/tribunal/execution/anim/default/frames/default_11
execute if score manosaba:data executingT matches 40 run kill @e[tag=ex_equip]
execute if score manosaba:data executingT matches 40 as @e[tag=Execution,type=mannequin] at @s run tp @s ~ ~-10 ~
execute if score manosaba:data executingT matches 40 run kill @e[tag=Execution,type=mannequin]
execute if score manosaba:data executingT matches 40 run kill @e[tag=Execution,type=snow_golem]
execute if score manosaba:data executingT matches 40 run function manosaba:framework/tribunal/execution/anim/display_entity_clear

#stopsound
execute if score manosaba:data executingT matches 40 run stopsound @a voice manosaba:gear
#sound
execute if score manosaba:data executingT matches 40 as @a[scores={volume=3}] at @s run playsound manosaba:gear voice @s ~ ~ ~ 0.6
execute if score manosaba:data executingT matches 40 as @a[scores={volume=2}] at @s run playsound manosaba:gear voice @s ~ ~ ~ 0.4
execute if score manosaba:data executingT matches 40 as @a[scores={volume=1}] at @s run playsound manosaba:gear voice @s ~ ~ ~ 0.2


#自减
execute if score manosaba:data executingT matches 1.. run schedule function manosaba:scoreboard/decrements/executing 1t
#自调用
execute if score manosaba:data executingT matches 1.. run schedule function manosaba:framework/tribunal/execution/anim/8/ex8_progress 1t