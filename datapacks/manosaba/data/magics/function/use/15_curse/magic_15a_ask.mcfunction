advancement revoke @s only magics:15_curse/magic15a
execute unless score @s MagicSort matches 15 run return fail
schedule function magics:magic_regive/15_curse/magic15a_regive 1t
tag @s add regive15a

execute if entity @s[scores={MP=40..,cd1=0}] run function magics:effection/15_curse/magic15a

