advancement revoke @s only magics:6_listen/magic6a
execute unless score @s MagicSort matches 6 run return fail
schedule function magics:magic_regive/6_listen/magic6a_regive 1t
tag @s add regive6a
execute if entity @s[scores={MP=30..,cd1=0}] run function magics:effection/6_listen/magic6a