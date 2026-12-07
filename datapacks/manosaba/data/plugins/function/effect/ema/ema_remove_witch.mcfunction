scoreboard players set @s pluginEmaTimer 0

#艾玛-亚里沙
execute if items entity @s container.27 minecraft:popped_chorus_fruit[minecraft:item_model="plugin:arisa"] \
run return run scoreboard players remove @a[distance=..5] dwitchProg 1

scoreboard players remove @s dwitchProg 1
