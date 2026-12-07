advancement revoke @s only magics:2_doctor/magic2a
execute unless score @s MagicSort matches 2 run return fail


schedule function magics:magic_regive/2_doctor/magic2a_regive 1t
tag @s add regive2a



execute if entity @s[scores={MP=70..,cd1=0,magic2=0}] run function magics:effection/2_doctor/magic2a_r1
execute if entity @s[scores={MP=35..,cd1=0,magic2=1}] run function magics:effection/2_doctor/magic2a_r2

