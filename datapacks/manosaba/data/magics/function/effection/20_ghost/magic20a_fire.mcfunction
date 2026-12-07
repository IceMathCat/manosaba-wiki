execute as @a[tag=ghost_a_effect] at @s run particle cloud ~ ~1 ~ 0.5 0.5 0.5 0.01 10 force
execute as @a[tag=ghost_a_effect] at @s run damage @s 2 magic

schedule function magics:effection/20_ghost/magic20a_fire 2s