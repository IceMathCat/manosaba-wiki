advancement revoke @s only magics:19_lantern/magic19b
execute unless score @s MagicSort matches 19 run return fail
schedule function magics:magic_regive/19_lantern/magic19b_regive 1t
tag @s add regive19b

execute if entity @s[scores={MP=80..,cd2=0}] run function magics:effection/19_lantern/magic19b

