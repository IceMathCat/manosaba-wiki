scoreboard players set @s pluginReiaTimer 0
execute as @a[scores={ready=1,dead=0},tag=!reia_look,distance=..8] at @s run rotate @s facing entity @p[tag=reia_look]
execute if items entity @s container.30 minecraft:popped_chorus_fruit[item_model="plugin:noa"] \
run scoreboard players add @s dwitchProg 1
