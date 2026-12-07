advancement revoke @s only magics:10_firework/magic10a
execute unless score @s MagicSort matches 10 run return fail
schedule function magics:magic_regive/10_firework/magic10a_regive 1t
tag @s add regive10a
execute if entity @s[scores={MP=80..,cd1=0}] run function magics:effection/10_firework/magic10a