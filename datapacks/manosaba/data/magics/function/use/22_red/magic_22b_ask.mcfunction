advancement revoke @s only magics:22_red/magic22b
execute unless score @s MagicSort matches 22 run return fail
schedule function magics:magic_regive/22_red/magic22b_regive 1t
tag @s add regive22b

execute if entity @s[scores={MP=100..,cd2=0}] run function magics:effection/22_red/magic22b

