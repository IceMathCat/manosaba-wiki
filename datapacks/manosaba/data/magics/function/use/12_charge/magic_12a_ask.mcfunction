advancement revoke @s only magics:12_charge/magic12a
execute unless score @s MagicSort matches 12 run return fail
schedule function magics:magic_regive/12_charge/magic12a_regive 1t
tag @s add regive12a
execute if entity @s[scores={MP=60..,cd1=0}] run function magics:effection/12_charge/magic12a