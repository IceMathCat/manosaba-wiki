advancement revoke @s only magics:18_spark/magic18b
execute unless score @s MagicSort matches 18 run return fail
schedule function magics:magic_regive/18_spark/magic18b_regive 1t
tag @s add regive18b

execute if entity @s[scores={MP=100..,cd2=0}] run function magics:effection/18_spark/magic18b

