advancement revoke @s only magics:20_ghost/magic20a
execute unless score @s MagicSort matches 20 run return fail
schedule function magics:magic_regive/20_ghost/magic20a_regive 1t
tag @s add regive20a

execute if entity @s[scores={MP=50..,cd1=0}] run function magics:effection/20_ghost/magic20a

