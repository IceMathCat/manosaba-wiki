advancement revoke @s only magics:15_curse/magic15b
execute unless score @s MagicSort matches 15 run return fail
schedule function magics:magic_regive/15_curse/magic15b_regive 1t
tag @s add regive15b

execute if entity @s[scores={MP=90..,cd2=0}] run function magics:effection/15_curse/magic15b

