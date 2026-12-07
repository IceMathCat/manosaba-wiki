# 建立双向绑定
# 将自己的 bond_target 设置为目标的 num
scoreboard players operation @s bond_target = #target_num tmp

# 将目标的 bond_target 设置为自己的 num（limit=1 防止意外匹配多个）
execute as @a if score @s num = #target_num tmp run scoreboard players operation @s bond_target = #self_num tmp

# 提示双方绑定成功
tellraw @s {"text":"羁绊建立成功","color":"green"}
execute as @a if score @s num = #target_num tmp run tellraw @s {"text":"羁绊建立成功","color":"green"}