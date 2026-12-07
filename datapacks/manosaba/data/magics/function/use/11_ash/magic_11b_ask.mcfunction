advancement revoke @s only magics:11_ash/magic11b
execute unless score @s MagicSort matches 11 run return fail
schedule function magics:magic_regive/11_ash/magic11b_regive 1t
tag @s add regive11b
execute if entity @s[scores={MP=80..,cd2=0}] run function magics:effection/11_ash/magic11b