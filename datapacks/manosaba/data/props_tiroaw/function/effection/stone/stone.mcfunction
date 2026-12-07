advancement revoke @s only props_tiroaw:stone
tag @s add using_stone
execute store result score @s using_time run time query gametime
schedule function props_tiroaw:effection/stone/hold_check 5t