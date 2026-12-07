scoreboard players set @s stressDebuff 0
execute store result score @s stressDebuff run random value 1..20

execute as @s at @s run playsound manosaba:ear_ringing ambient @s ~ ~ ~ 0.15 2

effect give @s[scores={stressDebuff=1..5}] slowness 10 1 true
effect give @s[scores={stressDebuff=1..5}] nausea 20 1 true
effect give @s[scores={stressDebuff=1..5}] darkness 9 1 true

effect give @s[scores={stressDebuff=6..8}] slowness 15 0 true
effect give @s[scores={stressDebuff=6..8}] wither 1 255 true
effect give @s[scores={stressDebuff=6..8}] blindness 7 1 true

effect give @s[scores={stressDebuff=9..12}] nausea 16 1 true
effect give @s[scores={stressDebuff=9..12}] hunger 10 0 true
effect give @s[scores={stressDebuff=9..12}] slowness 3 5 true
effect give @s[scores={stressDebuff=9..12}] blindness 2 0 true

effect give @s[scores={stressDebuff=13..15}] nausea 6 1 true
effect give @s[scores={stressDebuff=13..15}] poison 4 0 true
effect give @s[scores={stressDebuff=13..15}] slowness 3 0 true
effect give @s[scores={stressDebuff=13..15}] darkness 7 0 true

effect give @s[scores={stressDebuff=16..17}] hunger 10 1 true
effect give @s[scores={stressDebuff=16..17}] slowness 10 0 true
effect give @s[scores={stressDebuff=16..17}] darkness 12 0 true

damage @s[scores={stressDebuff=18}] 11 damage:extra_damage
execute as @s[scores={stressDebuff=18}] run function damage:damages/drown_damage/drown_moderate

damage @s[scores={stressDebuff=19}] 11 damage:extra_damage
execute as @s[scores={stressDebuff=19}] run function damage:damages/inwall_damage/inwall_moderate

damage @s[scores={stressDebuff=20}] 11 damage:extra_damage
execute as @s[scores={stressDebuff=20}] run function damage:damages/shock_damage/shock_moderate