advancement revoke @s only magics:6_listen/magic6b
execute unless score @s MagicSort matches 6 run return fail
schedule function magics:magic_regive/6_listen/magic6b_regive 1t
tag @s add regive6b
execute if entity @s[scores={MP=60..,cd2=0,magic2=1}] run function magics:effection/6_listen/magic6b