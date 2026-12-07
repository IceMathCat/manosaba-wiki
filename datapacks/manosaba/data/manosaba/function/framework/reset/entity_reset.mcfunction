
kill @e[type=item,tag=!savingbook]
execute as @e[type=mannequin,tag=Corpse] at @s run tp @s ~ ~-20 ~
kill @e[type=mannequin,tag=Corpse]
kill @e[type=interaction,tag=Corpse]
kill @e[type=mannequin,tag=Execution]
kill @e[tag=tempEntity]
#tags
tag @e remove selected