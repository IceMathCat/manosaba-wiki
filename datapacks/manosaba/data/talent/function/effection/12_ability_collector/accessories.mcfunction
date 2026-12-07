# 根据得分执行不同效果
execute as @a[scores={TalentSort=12,accessories_num=0}] run function talent:effection/12_ability_collector/accessories0
execute as @a[scores={TalentSort=12,accessories_num=1}] run function talent:effection/12_ability_collector/accessories1
execute as @a[scores={TalentSort=12,accessories_num=2}] run function talent:effection/12_ability_collector/accessories2
execute as @a[scores={TalentSort=12,accessories_num=3}] run function talent:effection/12_ability_collector/accessories3
execute as @a[scores={TalentSort=12,accessories_num=4..}] run function talent:effection/12_ability_collector/accessories4


