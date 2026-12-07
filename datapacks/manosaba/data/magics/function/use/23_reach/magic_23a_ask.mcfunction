advancement revoke @s only magics:23_reach/magic23a
execute unless score @s MagicSort matches 23 run return fail
schedule function magics:magic_regive/23_reach/magic23a_regive 1t
tag @s add regive23a

execute if entity @s[scores={MP=50..,cd1=0}] run function magics:effection/23_reach/magic23a

