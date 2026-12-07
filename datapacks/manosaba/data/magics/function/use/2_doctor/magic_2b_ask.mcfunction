advancement revoke @s only magics:2_doctor/magic2b
execute unless score @s MagicSort matches 2 run return fail

execute if entity @s[scores={MP=0..99}] run schedule function magics:magic_regive/2_doctor/magic2b_regive 1t
tag @s[scores={MP=0..99}] add regive2b
execute if entity @s[scores={cd2=1..}] run schedule function magics:magic_regive/2_doctor/magic2b_regive 1t
tag @s[scores={cd2=1..}] add regive2b

execute if entity @s[scores={MP=100..,cd2=0,magic2=1}] run function magics:effection/2_doctor/magic2b
