advancement revoke @s only magics:4_cat/magic4a
execute unless score @s MagicSort matches 4 run return fail
schedule function magics:magic_regive/4_cat/magic4a_regive 1t
tag @s add regive4a

execute if entity @s[scores={MP=40..,cd1=0}] run function magics:effection/4_cat/magic4a
