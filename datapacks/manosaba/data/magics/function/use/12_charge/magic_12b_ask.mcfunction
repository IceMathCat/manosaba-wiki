advancement revoke @s only magics:12_charge/magic12b
execute unless score @s MagicSort matches 12 run return fail
schedule function magics:magic_regive/12_charge/magic12b_regive 1t
tag @s add regive12b
execute if entity @s[scores={MP=80..,cd2=0}] run function magics:effection/12_charge/magic12b