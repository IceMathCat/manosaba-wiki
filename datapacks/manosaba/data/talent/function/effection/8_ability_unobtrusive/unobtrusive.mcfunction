# 重置干扰得分为0
execute as @a[scores={TalentSort=8}] run scoreboard players set @s unobtrusive_judge 0

# 周围12格有其他玩家，干扰得分+1
#execute as @a[scores={TalentSort=8}] at @s if entity @p[distance=0.01..12,limit=1] run scoreboard players set @s unobtrusive_judge 1
#execute as @a[scores={TalentSort=8}] at @s if entity @p[dx=12,dy=0,dz=12,limit=1] run scoreboard players set @s unobtrusive_judge 1
execute as @a[scores={TalentSort=8}] at @s if entity @p[dx=12,dy=2,dz=12,distance=0.01..,limit=1] run scoreboard players set @s unobtrusive_judge 1

# 根据干扰得分进入不同分支
execute as @a[scores={TalentSort=8}] if score @s unobtrusive_judge matches 0 run function talent:effection/8_ability_unobtrusive/timer
execute as @a[scores={TalentSort=8}] if score @s unobtrusive_judge matches 1 run function talent:effection/8_ability_unobtrusive/timer_reset

# 循环调度
schedule function talent:effection/8_ability_unobtrusive/unobtrusive 1s replace
