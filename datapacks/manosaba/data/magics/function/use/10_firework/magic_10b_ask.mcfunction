advancement revoke @s only magics:10_firework/magic10b
execute unless score @s MagicSort matches 10 run return fail
schedule function magics:magic_regive/10_firework/magic10b_regive 1t
tag @s add regive10b
execute if entity @s[scores={MP=80..,cd2=0}] run function magics:effection/10_firework/magic10b