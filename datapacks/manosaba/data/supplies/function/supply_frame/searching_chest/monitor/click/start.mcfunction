advancement revoke @s only supplies:interaction_with_minecart

tag @s add just_open_chest
data modify storage supplies:location_data UUID set from entity @s UUID
data modify storage supplies:location_data Pos set from entity @s Pos
data modify storage supplies:location_data Rotation set from entity @s Rotation

execute as @s run function supplies:supply_frame/searching_chest/monitor/click/search

