advancement revoke @s only plugins:kurobe/kurobe_attacked
execute if items entity @s container.28 minecraft:popped_chorus_fruit[item_model="plugin:kurobe"] \
run function plugins:effect/kurobe/kurobe_protect
