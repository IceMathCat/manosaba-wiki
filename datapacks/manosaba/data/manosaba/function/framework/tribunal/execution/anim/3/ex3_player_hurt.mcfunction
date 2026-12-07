
#玩家受伤音效
execute if score manosaba:data executingT matches 100.. run playsound minecraft:entity.player.hurt_on_fire block @a -113.5 40.00 469.5 1.5 1
execute if score manosaba:data executingT matches 100.. run playsound minecraft:block.fire.ambient block @a -113.5 40.00 469.5 1.5 1
execute if score manosaba:data executingT matches 100.. run playsound minecraft:entity.player.hurt_on_fire block @a -113.5 40.00 469.5 0.5 0

#受伤&回血
execute if score manosaba:data executingT matches 100.. as @a[scores={ready=1,dead=0},tag=isExecuting] run effect give @s instant_health 2 10 true
execute if score manosaba:data executingT matches 100.. as @a[scores={ready=1,dead=0},tag=isExecuting] run damage @s 10 minecraft:in_fire
execute if score manosaba:data executingT matches 100.. as @a[scores={ready=1,dead=0},tag=isExecuting] run effect give @s regeneration 3 127 true
#压力值
execute if score manosaba:data executingT matches 100..250 run scoreboard players add @a[scores={role=1,ready=1,dead=0}] dwitchProg 1

#自调用
execute if score manosaba:data executingT matches 120.. run schedule function manosaba:framework/tribunal/execution/anim/3/ex3_player_hurt 20t