advancement revoke @s only magics:8_invisibility/magic8a
execute unless score @s MagicSort matches 8 run return fail
schedule function magics:magic_regive/8_invisibility/magic8a_regive 1t
tag @s add regive8a

execute if entity @s[scores={MP=5..,cd1=0}] run function magics:effection/8_invisibility/magic8a
