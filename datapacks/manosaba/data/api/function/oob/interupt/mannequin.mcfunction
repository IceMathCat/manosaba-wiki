
#damage compute
scoreboard players set @s health 10239
execute store result score @s remove_health run data get entity @s Health 10
scoreboard players operation @s health -= @s remove_health
execute if entity @s[scores={health=..0}] run return fail
execute store result storage api:oob health float 0.1 run scoreboard players get @s health
data modify storage api:oob UUID set from entity @s profile.id

function api:oob/interupt/player with storage api:oob

tellraw @a ""

#clear
effect give @s invisibility infinite 1 true
tp @s ~ ~100 ~
kill @s