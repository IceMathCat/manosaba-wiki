advancement revoke @s only magics:18_spark/magic18a
execute unless score @s MagicSort matches 18 run return fail
schedule function magics:magic_regive/18_spark/magic18a_regive 1t
tag @s add regive18a

execute if entity @s[scores={MP=70..,cd1=0}] run function magics:effection/18_spark/magic18a

