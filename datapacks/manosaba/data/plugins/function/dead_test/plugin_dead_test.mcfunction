execute \
if items entity @s container.30 minecraft:popped_chorus_fruit[item_model="plugin:nanoka"] \
if items entity @s container.28 minecraft:popped_chorus_fruit[item_model="plugin:kurobe"] \
at @s if function plugins:effect/linkage/kurobes/kurobes_work run return fail

return 1