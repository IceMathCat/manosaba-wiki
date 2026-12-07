scoreboard players remove @a[tag=music,scores={music_time=1..}] music_time 1
execute as @a[tag=music] at @s run particle minecraft:note ~ ~2 ~ 0.5 0.5 0.5 0.1 1 force
execute if entity @a[tag=music,scores={music_time=1..}] run schedule function props_mtiao:effection/beauty/music 1t
execute as @a[tag=music,scores={music_time=0}] run function props_mtiao:effection/beauty/music_remove