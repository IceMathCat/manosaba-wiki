# 获取当前死亡次数
execute store result score #current_death tmp run scoreboard players get @s deathCount
# 获取上次记录的死亡次数
execute store result score #last_death tmp run scoreboard players get @s last_death

# 检测到死亡：先标记 death_triggered 防止重复触发，再执行同归于尽
execute if score #current_death tmp > #last_death tmp run scoreboard players set @s death_triggered 1
execute if score #current_death tmp > #last_death tmp run function talent:effection/13_ability_soul_bond/on_death

# 更新上次记录值
scoreboard players operation @s last_death = #current_death tmp