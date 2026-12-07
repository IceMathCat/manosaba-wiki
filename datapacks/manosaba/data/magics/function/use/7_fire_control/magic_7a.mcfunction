advancement revoke @s only magics:7_fire_control/magic7a
execute unless score @s MagicSort matches 7 run return fail
schedule function magics:magic_regive/7_fire_control/magic7a_regive 1t
tag @s add regive7a

execute if entity @s[scores={MP=100..,cd1=0}] run function magics:effection/7_fire_control/magic7a
