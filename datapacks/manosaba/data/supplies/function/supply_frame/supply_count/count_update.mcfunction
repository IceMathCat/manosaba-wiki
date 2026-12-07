scoreboard players set #supplies:frame alive 0
execute as @a[scores={dead=0}] run scoreboard players add #supplies:frame alive 1
scoreboard players add #supplies:frame alive 2
execute store result storage supplies:data count short 1 run scoreboard players get #supplies:frame alive
execute store result storage supplies:data limit short 2 run scoreboard players get #supplies:frame alive
execute store result storage supplies:data clear_count short 0.5 run scoreboard players get #supplies:frame alive
