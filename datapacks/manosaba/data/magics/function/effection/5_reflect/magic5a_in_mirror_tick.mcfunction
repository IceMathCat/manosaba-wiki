playsound minecraft:block.conduit.ambient.short ambient @s ~ ~ ~ 1 0
playsound manosaba:ear_ringing ambient @s ~ ~ ~ 0.1 2
scoreboard players remove @s reflect5_time 1
execute if score @s reflect5_time matches 0 run return run function magics:effection/5_reflect/magic5a_teleport_back
execute at @s positioned ~22 ~26 ~10072 run particle minecraft:electric_spark ~ ~ ~
execute if entity @s[scores={magic2=1}] as @a[scores={dead=0,ready=1}] unless score @s MagicSort matches 5 at @s positioned ~-22 ~-26 ~-10072 run particle minecraft:end_rod ~ ~1 ~ 0.3 0.8 0.3 0.0005 5 force
execute positioned 454.5 -18 -9602.5 unless entity @s[distance=..1000] run kill @s