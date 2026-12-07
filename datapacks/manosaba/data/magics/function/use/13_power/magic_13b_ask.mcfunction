advancement revoke @s only magics:13_power/magic13b
execute unless score @s MagicSort matches 13 run return fail
schedule function magics:magic_regive/13_power/magic13b_regive 1t
tag @s add regive13b
execute if entity @s[scores={MP=90..,cd2=0,magic2=1}] run function magics:effection/13_power/magic13b