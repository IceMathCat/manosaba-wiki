advancement revoke @s only magics:16_fly/magic16b
execute unless score @s MagicSort matches 16 run return fail
schedule function magics:magic_regive/16_fly/magic16b_regive 1t
tag @s add regive16b

execute if entity @s[scores={MP=40..,cd2=0}] run function magics:effection/16_fly/magic16b

