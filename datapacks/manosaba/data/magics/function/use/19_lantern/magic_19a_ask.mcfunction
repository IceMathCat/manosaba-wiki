advancement revoke @s only magics:19_lantern/magic19a
execute unless score @s MagicSort matches 19 run return fail
schedule function magics:magic_regive/19_lantern/magic19a_regive 1t
tag @s add regive19a

execute if entity @s[scores={MP=20..,cd1=0}] run function magics:effection/19_lantern/magic19a

