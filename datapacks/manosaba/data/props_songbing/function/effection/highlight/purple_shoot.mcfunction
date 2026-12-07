particle dragon_breath
execute as @e[type=player,distance=1..2,tag=!spell_shooter] run effect give @s blindness 5 1 true
execute as @e[type=player,distance=1..2,tag=!spell_shooter] run effect give @s slowness 5 0 true
execute if block ~ ~ ~ air positioned ^ ^ ^1 run function props_songbing:effection/highlight/purple_shoot