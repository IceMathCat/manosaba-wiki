advancement revoke @s only magics:17_vampire/magic17a
execute unless score @s MagicSort matches 17 run return fail
schedule function magics:magic_regive/17_vampire/magic17a_regive 1t
tag @s add regive17a
execute if entity @s[scores={MP=80..,cd1=0}] run function magics:effection/17_vampire/magic17a
