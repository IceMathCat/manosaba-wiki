advancement revoke @s only magics:24_portal/magic24b
execute unless score @s MagicSort matches 24 run return fail
schedule function magics:magic_regive/24_portal/magic24b_regive 1t
tag @s add regive24b

execute if entity @s[scores={MP=85..,cd2=0}] run function magics:effection/24_portal/magic24b

