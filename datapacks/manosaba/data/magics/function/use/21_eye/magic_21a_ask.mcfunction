advancement revoke @s only magics:21_eye/magic21a
execute unless score @s MagicSort matches 21 run return fail
schedule function magics:magic_regive/21_eye/magic21a_regive 1t
tag @s add regive21a

execute if entity @s[scores={MP=15..,cd1=0}] run function magics:effection/21_eye/magic21a

