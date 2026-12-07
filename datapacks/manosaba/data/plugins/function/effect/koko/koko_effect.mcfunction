execute store result storage plugin:koko num int 1 run scoreboard players get @s num

execute unless items entity @s container.30 minecraft:popped_chorus_fruit[item_model="plugin:koko"] \
run return run function plugins:effect/koko/koko_bossbar_invisible with storage plugin:koko

tag @s add koko_count
scoreboard players set @s pluginKokoCount 0
execute as @a[scores={ready=1,dead=0},tag=!koko_count,distance=..16] run scoreboard players add @p[tag=koko_count] pluginKokoCount 1
tag @s remove koko_count
execute store result storage plugin:koko count int 1 run scoreboard players get @s pluginKokoCount
function plugins:effect/koko/koko_bossbar_value with storage plugin:koko
