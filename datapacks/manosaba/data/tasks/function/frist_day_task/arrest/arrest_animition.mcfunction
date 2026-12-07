execute as @a[tag=be_late,nbt={OnGround:1b}] at @s run fill ~ ~1 ~ ~ ~2 ~ barrier replace air
execute if entity @a[tag=be_late] run schedule function tasks:frist_day_task/arrest/arrest_animition 1t