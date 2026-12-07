advancement revoke @s only magics:5_reflect/magic5a
execute unless score @s MagicSort matches 5 run return fail
schedule function magics:magic_regive/5_reflect/magic5a_regive 1t
tag @s add regive5a

execute if entity @s[scores={MP=80..,cd1=0}] run function magics:effection/5_reflect/magic5a
