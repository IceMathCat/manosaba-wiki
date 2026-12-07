advancement revoke @s only magics:1_ice/magic1b


execute unless score @s MagicSort matches 1 run return fail

execute if entity @s[scores={MP=0..99}] run schedule function magics:magic_regive/1_ice/magic1b_regive 1t
tag @s[scores={MP=0..99}] add regive1b
execute if entity @s[scores={cd2=1..}] run schedule function magics:magic_regive/1_ice/magic1b_regive 1t
tag @s[scores={cd2=1..}] add regive1b
tag @s[scores={MP=100..,cd2=0,magic2=1}] add 1b
execute if entity @s[scores={MP=100..,cd2=0,magic2=1}] run schedule function magics:effection/1_ice/magic1b 1t