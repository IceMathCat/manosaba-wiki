execute store result score @p[tag=using_dagger] last_using_time run time query gametime
scoreboard players operation @p[tag=using_dagger] last_using_time -= @p[tag=using_dagger] using_time
execute as @p[tag=using_dagger] if score @s last_using_time matches 0..20 run scoreboard players add @s immolate 1
execute as @p[tag=using_dagger] if score @s last_using_time matches 0..20 as @s run schedule function props_tiroaw:asks/common/immolate 1t
execute as @p[tag=using_dagger] unless score @s last_using_time matches 0..20 run scoreboard players set @s immolate -1
execute as @p[tag=using_dagger] unless score @s last_using_time matches 0..20 run tag @s remove using_dagger