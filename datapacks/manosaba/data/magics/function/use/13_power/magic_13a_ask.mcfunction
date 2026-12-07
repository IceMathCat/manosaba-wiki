advancement revoke @s only magics:13_power/magic13a
execute unless score @s MagicSort matches 13 run return fail
schedule function magics:magic_regive/13_power/magic13a_regive 1t
tag @s add regive13a
execute if entity @s[scores={MP=60..,cd1=0}] run function magics:effection/13_power/magic13a