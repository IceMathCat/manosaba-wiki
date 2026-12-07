scoreboard players add @s pluginReiaTimer 1
tag @s add reia_look

execute if items entity @s container.30 minecraft:popped_chorus_fruit[item_model="plugin:noa"] \
if score @s pluginReiaTimer matches 6.. if entity @a[scores={ready=1,dead=0},tag=!reia_look,distance=..8] \
run function plugins:effect/reia/reia_looking

execute if score @s pluginReiaTimer matches 15.. if entity @a[scores={ready=1,dead=0},tag=!reia_look,distance=..8] \
run function plugins:effect/reia/reia_looking

tag @s remove reia_look