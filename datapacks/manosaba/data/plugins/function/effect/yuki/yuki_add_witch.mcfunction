execute unless items entity @s container.27 minecraft:popped_chorus_fruit[item_model="plugin:yuki"] run return fail
execute if items entity @s container.28 minecraft:popped_chorus_fruit[item_model="plugin:hiro"] \
run return run scoreboard players add @s dwitchProg 30
scoreboard players add @s dwitchProg 15
