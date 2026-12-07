advancement revoke @s only magics:4_cat/magic4b
execute unless score @s MagicSort matches 4 run return fail
schedule function magics:magic_regive/4_cat/magic4b_regive 1t
tag @s add regive4b

execute if entity @s[scores={MP=80..,cd2=0}] run function magics:effection/4_cat/magic4b
