advancement revoke @s only magics:8_invisibility/magic8b
execute unless score @s MagicSort matches 8 run return fail
schedule function magics:magic_regive/8_invisibility/magic8b_regive 1t
tag @s add regive8b

execute if entity @s[scores={MP=80..,cd2=0}] run function magics:effection/8_invisibility/magic8b
