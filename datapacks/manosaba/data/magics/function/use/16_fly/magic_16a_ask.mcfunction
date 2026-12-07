advancement revoke @s only magics:16_fly/magic16a
execute unless score @s MagicSort matches 16 run return fail

schedule function magics:magic_regive/16_fly/magic16a_regive 1t
tag @s add regive16a

execute if entity @s[scores={MP=50..,cd1=0}] run function magics:effection/16_fly/magic16a

