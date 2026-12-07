advancement revoke @s only plugins:maago/maago_attack
execute if items entity @s container.27 minecraft:popped_chorus_fruit[item_model="plugin:maago"] \
run function plugins:effect/maago/maago_recover
