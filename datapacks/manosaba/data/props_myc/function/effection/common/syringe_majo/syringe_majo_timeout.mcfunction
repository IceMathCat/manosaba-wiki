#effects
effect give @s poison 180 20
effect give @s slowness 30 1
effect give @s mining_fatigue 30 2
effect give @s nausea 18 1
effect give @s darkness 6 2
effect give @s blindness 6 2
effect give @s[scores={role=4}] regeneration infinite 1 true
#sound
execute as @s at @s run playsound minecraft:entity.warden.death ambient @a ~ ~ ~ 1 0.1
