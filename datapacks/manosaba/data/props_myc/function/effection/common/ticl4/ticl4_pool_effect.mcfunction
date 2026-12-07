
#particle
execute if score @s ticl4SusT matches 17..20 run particle dust{color:[1.0,1.0,1.0],scale:2} ~ ~ ~ 1.7 1.7 1.7 0.01 300 force
execute if score @s ticl4SusT matches 13..16 run particle dust{color:[1.0,1.0,1.0],scale:3} ~ ~ ~ 2.0 2.0 2.0 0.01 450 force
execute if score @s ticl4SusT matches 8..12 run particle dust{color:[1.0,1.0,1.0],scale:4} ~ ~ ~ 2.2 2.2 2.2 0.01 600 force
execute if score @s ticl4SusT matches 1..7 run particle dust{color:[1.0,1.0,1.0],scale:4} ~ ~ ~ 2.4 2.4 2.4 0.01 700 force
#damage
execute as @a[scores={ready=1,dead=0},distance=..5] run damage @s 1 in_fire
#effects
effect give @a[scores={ready=1,dead=0},distance=..5] slowness 3 0 true
effect give @a[scores={ready=1,dead=0},distance=..5] blindness 4 0 true
effect give @a[scores={ready=1,dead=0},distance=..5] darkness 4 0 true