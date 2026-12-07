advancement revoke @s only magics:23_reach/magic23b
execute unless score @s MagicSort matches 23 run return fail
schedule function magics:magic_regive/23_reach/magic23b_regive 1t
tag @s add regive23b

execute if entity @s[scores={MP=80..,cd2=0}] run function magics:effection/23_reach/magic23b

