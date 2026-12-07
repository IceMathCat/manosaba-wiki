advancement revoke @s only magics:14_gravity_control/magic14b
execute unless score @s MagicSort matches 14 run return fail

schedule function magics:magic_regive/14_gravity_control/magic14b_regive 1t
tag @s add regive14b

execute if entity @s[scores={MP=40..,cd2=0,magic2=1}] run function magics:effection/14_gravity_control/magic14b

