# 重置干扰得分为0
execute as @a[scores={TalentSort=17}] run scoreboard players set @s unseen_judge 0

# 检测玩家是否在移动（破坏条件时干扰得分+1）
execute as @a[scores={TalentSort=17}] at @s if predicate talent:unseen_move run scoreboard players set @s unseen_judge 1

# 根据干扰得分进入不同分支
execute as @a[scores={TalentSort=17}] if score @s unseen_judge matches 0 run function talent:effection/17_ability_unseen/timer
execute as @a[scores={TalentSort=17}] if score @s unseen_judge matches 1 run function talent:effection/17_ability_unseen/reset

# 循环调度
schedule function talent:effection/17_ability_unseen/unseen 1s replace