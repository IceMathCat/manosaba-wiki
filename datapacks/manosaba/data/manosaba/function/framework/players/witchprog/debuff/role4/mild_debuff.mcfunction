scoreboard players set @s stressDebuff 0
execute store result score @s stressDebuff run random value 1..17

execute as @s at @s run playsound manosaba:ear_ringing ambient @s ~ ~ ~ 0.075 1.2

effect give @s[scores={stressDebuff=1..5}] slowness 3 0 true
effect give @s[scores={stressDebuff=1..5}] nausea 7 1 true

effect give @s[scores={stressDebuff=6..8}] slowness 3 0 true
effect give @s[scores={stressDebuff=6..8}] wither 2 0 true

effect give @s[scores={stressDebuff=9..12}] nausea 10 1 true

effect give @s[scores={stressDebuff=13..15}] nausea 6 1 true
effect give @s[scores={stressDebuff=13..15}] poison 2 0 true

effect give @s[scores={stressDebuff=16..17}] hunger 3 1 true
effect give @s[scores={stressDebuff=16..17}] slowness 3 0 true