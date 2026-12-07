#particle
particle minecraft:lava -114 33.5 469 3 3 3 1 64

#玩家受伤音效
execute if score manosaba:data executingT matches 100.. run playsound minecraft:entity.player.hurt_on_fire block @a -113.5 35.00 469.5 1.5 1
execute if score manosaba:data executingT matches 100.. run playsound minecraft:block.fire.ambient block @a -113.5 35.00 469.5 1.5 1
execute if score manosaba:data executingT matches 100.. run playsound minecraft:entity.player.hurt_on_fire block @a -113.5 35.00 469.5 0.5 0
#压力值
execute if score manosaba:data executingT matches 100..230 run scoreboard players add @a[scores={role=1,ready=1,dead=0}] dwitchProg 1

#受伤&回血
execute if score manosaba:data executingT matches 100.. as @a[scores={ready=1,dead=0},tag=isExecuting] run effect give @s instant_health 2 10 true
execute if score manosaba:data executingT matches 100.. as @a[scores={ready=1,dead=0},tag=isExecuting] run damage @s 10 minecraft:fireball
execute if score manosaba:data executingT matches 100.. as @a[scores={ready=1,dead=0},tag=isExecuting] run effect give @s regeneration 3 127 true

#自调用
execute if score manosaba:data executingT matches 120.. run schedule function manosaba:framework/tribunal/execution/anim/2/ex2_player_hurt 20t
execute if score manosaba:data executingT matches 71..119 run schedule function manosaba:framework/tribunal/execution/anim/2/ex2_player_hurt 30t