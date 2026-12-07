execute store result score @a[tag=using_stone] last_using_time run time query gametime
execute as @a[tag=using_stone] run scoreboard players operation @s last_using_time -= @s using_time
execute as @a[tag=using_stone] unless score @s last_using_time matches 0..2 run function props_tiroaw:effection/stone/attack