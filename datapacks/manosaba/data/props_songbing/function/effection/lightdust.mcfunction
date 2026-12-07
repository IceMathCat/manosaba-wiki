effect give @a[distance=0.1..5] minecraft:glowing 3 0
effect clear @s glowing
particle enchant ~ ~2 ~ 0.5 0.5 0.5 0.1 200 force
particle enchant ~ ~1 ~ 0.5 0.5 0.5 0.1 200 force
playsound minecraft:block.fire.extinguish player @a[distance=0.1..5]
playsound minecraft:block.fire.extinguish player @s
advancement revoke @s only props_songbing:lightdust

