##跳过条件值计算 --符合条件的进程start中调用

#get alive player count
execute as @a[scores={ready=1,dead=0}] run scoreboard players add skip:alive alive 1

#const
scoreboard players set skip:const2 alive 2
scoreboard players set skip:const3 alive 3

#calc. mult.2/3
scoreboard players operation skip:alive alive *= skip:const2 alive
scoreboard players operation skip:alive alive /= skip:const3 alive

#result
scoreboard players operation skip:need alive = skip:alive alive

#player_count_reset
scoreboard players reset skip:alive alive
scoreboard players reset skip:const2 alive
scoreboard players reset skip:const3 alive
