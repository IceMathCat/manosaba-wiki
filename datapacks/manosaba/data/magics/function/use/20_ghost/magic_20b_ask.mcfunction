advancement revoke @s only magics:20_ghost/magic20b
execute unless score @s MagicSort matches 20 run return fail
schedule function magics:magic_regive/20_ghost/magic20b_regive 1t
tag @s add regive20b

execute if entity @s[scores={MP=100..,cd2=0}] run function magics:effection/20_ghost/magic20b

