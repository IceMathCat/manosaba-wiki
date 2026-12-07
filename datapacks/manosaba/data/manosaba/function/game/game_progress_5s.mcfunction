##delay 5s

#companionT -> affinity
function manosaba:framework/players/affinity/main/plus/companion/companion_t_affinity

#HPRsave --
scoreboard players remove @a[scores={ready=1,dead=0,HPRsave=1..}] HPRsave 1

#HPRsave test
execute as @a[scores={ready=1,dead=0,HPRsave=20..}] run function damage:regens/regen_debuff_test

#场上无玩家自动结束对局
execute unless entity @a[scores={ready=1,dead=0}] run schedule function manosaba:game/game_end/game_end_detect 5s

#自调用
execute if score manosaba:data Gaming matches 1 run schedule function manosaba:game/game_progress_5s 5s
