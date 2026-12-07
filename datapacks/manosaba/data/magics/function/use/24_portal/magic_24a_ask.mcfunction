advancement revoke @s only magics:24_portal/magic24a
execute unless score @s MagicSort matches 24 run return fail
schedule function magics:magic_regive/24_portal/magic24a_regive 1t
tag @s add regive24a

execute if entity @s[scores={MP=70..,cd1=0}] run function magics:effection/24_portal/magic24a

