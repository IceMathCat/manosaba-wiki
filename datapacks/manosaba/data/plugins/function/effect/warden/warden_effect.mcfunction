
scoreboard players set #plugin:warden pluginWardenTimer 0
clear @s popped_chorus_fruit[item_model="plugin:warden"] 1
schedule function plugins:effect/warden/warden_work 10t replace
return 1
