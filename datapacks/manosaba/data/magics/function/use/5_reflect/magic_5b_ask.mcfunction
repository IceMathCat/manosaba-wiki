advancement revoke @s only magics:5_reflect/magic5b
execute unless score @s MagicSort matches 5 run return fail
schedule function magics:magic_regive/5_reflect/magic5b_regive 1t
tag @s add regive5b
