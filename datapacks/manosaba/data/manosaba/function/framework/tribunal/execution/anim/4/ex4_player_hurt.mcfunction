
#玩家受伤音效
execute if score manosaba:data executingT matches 100.. run playsound minecraft:entity.player.hurt_drown player @a -115.5 32 472.5 1 0
execute if score manosaba:data executingT matches 100.. run playsound minecraft:entity.cat.hiss block @a -115.5 32 472.5 0.3 0.65
#受伤&回血
execute if score manosaba:data executingT matches 100.. as @a[scores={ready=1,dead=0},tag=isExecuting] run effect give @s instant_health 2 10 true
execute if score manosaba:data executingT matches 100.. as @a[scores={ready=1,dead=0},tag=isExecuting] run damage @s 10 minecraft:drown
execute if score manosaba:data executingT matches 100.. as @a[scores={ready=1,dead=0},tag=isExecuting] run effect give @s regeneration 3 127 true

#自调用
execute if score manosaba:data executingT matches 120.. run schedule function manosaba:framework/tribunal/execution/anim/4/ex4_player_hurt 20t