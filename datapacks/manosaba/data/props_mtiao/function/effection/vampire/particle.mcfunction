execute as @a[tag=vampire] at @s run particle crimson_spore ~ ~1 ~ 0.5 0.5 0.5 0.1 1
execute if entity @a[tag=vampire] run schedule function props_mtiao:effection/vampire/crystallization 1t
