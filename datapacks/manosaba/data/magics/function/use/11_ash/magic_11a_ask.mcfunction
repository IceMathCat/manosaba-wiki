advancement revoke @s only magics:11_ash/magic11a
execute unless score @s MagicSort matches 11 run return fail
schedule function magics:magic_regive/11_ash/magic11a_regive 1t
tag @s add regive11a
execute if entity @s[scores={MP=40..,cd1=0}] run function magics:effection/11_ash/magic11a