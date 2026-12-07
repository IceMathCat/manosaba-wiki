advancement revoke @s only magics:9_turn/magic9b
execute unless score @s MagicSort matches 9 run return fail
schedule function magics:magic_regive/9_turn/magic9b_regive 1t
tag @s add regive9b
execute if entity @s[scores={MP=60..,cd2=0}] run function magics:effection/9_turn/magic9b