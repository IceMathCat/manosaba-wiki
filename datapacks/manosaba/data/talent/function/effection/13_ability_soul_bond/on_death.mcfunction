# 获取绑定目标的 num
execute store result score #target_num tmp run scoreboard players get @s bond_target

# 标记对方为已触发（防止对方死亡后反向击杀），再杀死对方
execute as @a if score @s num = #target_num tmp run scoreboard players set @s death_triggered 1
execute as @a if score @s num = #target_num tmp run kill @s