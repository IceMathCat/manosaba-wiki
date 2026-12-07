## every 3tick progress

##dwitchProg =! 0
execute as @a unless entity @s[scores={ready=1,dead=0,dwitchProg=-5..5}] run function manosaba:framework/players/always_title/wcp_operate

execute if score manosaba:data judge_start matches 1 as @a[scores={dead=0,profile=1..}] run function manosaba:interactive_props/effection/profile/check

##自调用
execute if score manosaba:data Gaming matches 1 run schedule function manosaba:game/game_progress_3t 3t