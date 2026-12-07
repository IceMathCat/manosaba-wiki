# 通过clear 0个物品检测数量并存入fruit
execute as @a[scores={TalentSort=12}] run clear @s popped_chorus_fruit 0
execute as @a[scores={TalentSort=12}] store result score @s accessories_num run clear @s popped_chorus_fruit 0
# 检测遗物和先前遗物数量是否不同，不同则执行对应效果函数
execute as @a[scores={TalentSort=12}] unless score @s accessories_num = @s accessories_numOld run function talent:effection/12_ability_collector/accessories

# 每秒自循环
schedule function talent:effection/12_ability_collector/collector 1s replace