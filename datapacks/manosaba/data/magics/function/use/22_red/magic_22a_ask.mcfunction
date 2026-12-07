advancement revoke @s only magics:22_red/magic22a
execute unless score @s MagicSort matches 22 run return fail
schedule function magics:magic_regive/22_red/magic22a_regive 1t
tag @s add regive22a

execute if entity @s[scores={MP=70..,cd1=0}] run function magics:effection/22_red/magic22a

