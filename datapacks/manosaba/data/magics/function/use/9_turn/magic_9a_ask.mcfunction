advancement revoke @s only magics:9_turn/magic9a
execute unless score @s MagicSort matches 9 run return fail
schedule function magics:magic_regive/9_turn/magic9a_regive 1t
tag @s add regive9a
execute if entity @s[scores={MP=30..,cd1=0}] run function magics:effection/9_turn/magic9a