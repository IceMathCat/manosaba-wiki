particle dragon_breath
tag @s add spell_shooter
execute unless entity @a[tag=spell_shooter,distance=..3] run execute as @a[distance=..2.5] run effect give @s blindness 5 0 true
execute unless entity @a[tag=spell_shooter,distance=..3] run execute as @a[distance=..2.5] run effect give @s slowness 5 255 true
execute unless entity @a[tag=spell_shooter,distance=..3] run execute as @a[distance=..2.5] run effect give @s absorption 5 4 true
execute unless entity @a[tag=spell_shooter,distance=..3] run execute as @a[distance=..2.5] run effect give @s minecraft:mining_fatigue 5 4 true
execute if block ~ ~ ~ air positioned ^ ^ ^1 run function props_songbing:effection/highlight/painter_skill/purple_shoot