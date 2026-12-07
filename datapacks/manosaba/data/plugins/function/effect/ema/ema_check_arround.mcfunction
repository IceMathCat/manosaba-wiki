tag @s add ema_check
execute if entity @a[scores={ready=1,dead=0},tag=!ema_check,distance=..5] \
run scoreboard players add @s pluginEmaTimer 1
tag @s remove ema_check

execute if score @s pluginEmaTimer matches 16 \
at @s run function plugins:effect/ema/ema_remove_witch
