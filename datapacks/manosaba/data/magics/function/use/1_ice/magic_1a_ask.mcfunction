advancement revoke @s only magics:1_ice/magic1a

execute unless score @s MagicSort matches 1 run return fail

schedule function magics:magic_regive/1_ice/magic1a_regive 1t
tag @s add regive1a
execute if entity @s[scores={MP=30..,cd1=0}] run function magics:effection/1_ice/magic1a with entity @s
