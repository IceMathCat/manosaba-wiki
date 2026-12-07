scoreboard players set #task:frame alive 0
execute as @a[scores={ready=1,dead=0}] run scoreboard players add #task:frame alive 1
scoreboard players set #task:frame exit_compute 2
scoreboard players operation #task:frame alive /= #task:frame exit_compute
scoreboard players set #task:frame exit_factor 20

$scoreboard players add #task:frame exit_factor $(exit_addition)
scoreboard players operation #task:frame exit_factor -= #task:frame alive