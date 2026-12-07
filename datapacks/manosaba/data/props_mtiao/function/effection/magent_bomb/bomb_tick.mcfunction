#自调用激活计时
scoreboard players remove @e[scores={bomb_timer=1..}] bomb_timer 1
execute as @e[tag=host,scores={bomb_timer=0}] run function props_mtiao:effection/magent_bomb/ready
execute if entity @e[tag=host,scores={bomb_timer=1..}] run schedule function props_mtiao:effection/magent_bomb/bomb_tick 1t