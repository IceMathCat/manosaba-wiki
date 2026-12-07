effect give @s minecraft:luck 2 0 true
scoreboard players add @s pluginEmaMeruruTimer 1
execute if score @s pluginEmaMeruruTimer matches 30.. \
run function plugins:effect/linkage/ema_meruru/ema_meruru_effect
