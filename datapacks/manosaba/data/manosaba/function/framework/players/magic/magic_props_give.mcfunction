##需要已分配完 MagicSort num ，自调用进程
#tag random +
tag @r[scores={isAssignSkill=0}] add assign_skill

#storage
execute store result storage magic:data sort int 1.0 run scoreboard players get @a[tag=assign_skill,limit=1] MagicSort
execute store result storage magic:data num int 1.0 run scoreboard players get @a[tag=assign_skill,limit=1] num
#props assign
execute as @a[tag=assign_skill] run function manosaba:framework/players/magic/magic_props_give_macro with storage magic:data

#storage clear
data remove storage magic:data sort
data remove storage magic:data num

#scoreboard
scoreboard players set @a[tag=assign_skill] isAssignSkill 1
#tag (-)
tag @a remove assign_skill
#recheck - refunc
execute if entity @a[scores={ready=1,isAssignSkill=0}] run schedule function manosaba:framework/players/magic/magic_props_give 1t
