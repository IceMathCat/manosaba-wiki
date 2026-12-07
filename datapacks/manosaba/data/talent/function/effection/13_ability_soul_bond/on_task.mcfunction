scoreboard players add @s task_count 1
execute store result score #self_num tmp run scoreboard players get @s num
execute store result score #self_count tmp run scoreboard players get @s task_count
execute store result score #target_num tmp run scoreboard players get @s bond_target

# 为目标玩家打标签并获取其任务计数
execute as @a if score @s num = #target_num tmp run tag @s add target_temp
execute as @a[tag=target_temp] store result score #target_count tmp run scoreboard players get @s task_count

# 清除临时标签（精准清除）
tag @a[tag=target_temp] remove target_temp

# 判断双方任务数是否都 >= 3，且自己未领奖
execute if score #self_count tmp matches 3.. if score #target_count tmp matches 3.. if score @s reward_given matches 0 run tag @s add ready_reward

# 给自己发奖
execute as @s[tag=ready_reward] run function talent:effection/13_ability_soul_bond/reward_helper
execute as @s[tag=ready_reward] run scoreboard players set @s reward_given 1

# 给对方发奖（如果对方也没领过）
execute as @a if score @s num = #target_num tmp if score @s reward_given matches 0 run tag @s add target_ready
execute as @a[tag=target_ready] run function talent:effection/13_ability_soul_bond/reward_helper
execute as @a[tag=target_ready] run scoreboard players set @s reward_given 1

# 清理标签（精准清除）
tag @s remove ready_reward
tag @a[tag=target_ready] remove target_ready