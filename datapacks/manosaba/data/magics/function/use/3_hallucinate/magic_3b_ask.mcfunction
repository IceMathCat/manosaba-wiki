advancement revoke @s only magics:3_hallucinate/magic3b
execute unless score @s MagicSort matches 3 run return fail
schedule function magics:magic_regive/3_hallucinate/magic3b_regive 1t
tag @s add regive3b

execute if entity @s[scores={MP=10..,cd2=0}] run function magics:effection/3_hallucinate/magic3b
