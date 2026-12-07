scoreboard players set @s stressDebuff 0
execute store result score @s stressDebuff run random value 1..20

execute as @s at @s run playsound manosaba:ear_ringing ambient @s ~ ~ ~ 0.11 1.7

effect give @s[scores={stressDebuff=1..5}] slowness 3 1 true
effect give @s[scores={stressDebuff=1..5}] nausea 12 1 true

effect give @s[scores={stressDebuff=6..8}] slowness 5 0 true
effect give @s[scores={stressDebuff=6..8}] wither 3 0 true

effect give @s[scores={stressDebuff=9..12}] nausea 16 1 true
effect give @s[scores={stressDebuff=9..12}] hunger 10 0 true

effect give @s[scores={stressDebuff=13..15}] nausea 6 1 true
effect give @s[scores={stressDebuff=13..15}] poison 2 0 true
effect give @s[scores={stressDebuff=13..15}] slowness 3 0 true

effect give @s[scores={stressDebuff=16..17}] hunger 3 1 true
effect give @s[scores={stressDebuff=16..17}] slowness 3 0 true


damage @s[scores={stressDebuff=18}] 2 damage:extra_damage
execute as @s[scores={stressDebuff=18}] run function damage:damages/drown_damage/drown_mild

damage @s[scores={stressDebuff=19}] 2 damage:extra_damage
execute as @s[scores={stressDebuff=19}] run function damage:damages/inwall_damage/inwall_mild

damage @s[scores={stressDebuff=20}] 2 damage:extra_damage
execute as @s[scores={stressDebuff=20}] run function damage:damages/shock_damage/shock_mild