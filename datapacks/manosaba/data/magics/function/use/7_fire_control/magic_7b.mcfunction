advancement revoke @s only magics:7_fire_control/magic7b
execute unless score @s MagicSort matches 7 run return fail
schedule function magics:magic_regive/7_fire_control/magic7b_regive 1t
tag @s add regive7b