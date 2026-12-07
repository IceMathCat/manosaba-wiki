advancement revoke @s only plugins:arisa/player_attack
#execute unless items entity @s weapon.mainhand * \
execute if items entity @s container.27 minecraft:popped_chorus_fruit[minecraft:item_model="plugin:arisa"] \
run function plugins:effect/arisa/arisa_fire
