tag @s add active
data modify entity @s data.player_num set value 0
data modify entity @s data.player_chain append from storage supplies:location_data
tag @a remove just_open_chest
