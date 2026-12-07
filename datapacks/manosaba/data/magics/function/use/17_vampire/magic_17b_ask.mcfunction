advancement revoke @s only magics:17_vampire/magic17b
execute unless score @s MagicSort matches 17 run return fail
schedule function magics:magic_regive/17_vampire/magic17b_regive 1t
tag @s add regive17b
execute if entity @s[scores={MP=90..,cd2=0}] run function magics:effection/17_vampire/magic17b
