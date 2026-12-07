tag @s add nanoka_check
execute unless entity @a[scores={ready=1,dead=0},tag=!nanoka_check,distance=..6] \
run scoreboard players add @s pluginNanokaTimer 1
tag @s remove nanoka_check

execute if score @s pluginNanokaTimer matches 16 \
run function plugins:effect/nanoka/nanoka_remove_witch
