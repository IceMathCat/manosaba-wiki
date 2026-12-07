advancement revoke @s only magics:14_gravity_control/magic14a
execute unless score @s MagicSort matches 14 run return fail

schedule function magics:magic_regive/14_gravity_control/magic14a_regive 1t
tag @s add regive14a

execute unless entity @s[scores={MP=40..,cd1=0}] run return fail

execute unless predicate manosaba:is_sneaking run return run function magics:effection/14_gravity_control/magic14a

scoreboard players operation @s general_compute = @s witchProg
scoreboard players add @s general_compute 10
execute store result storage magic:data duration int 0.5 run scoreboard players get @s general_compute
function magics:effection/14_gravity_control/magic14a_self/levitation_apply with storage magic:data

