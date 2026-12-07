##自调用检测武器物品是否落地

#落地检测
execute as @e[type=item,tag=weapon_dropping] if predicate manosaba:on_ground at @s run function manosaba:weapon/api/drop/drop_effect with entity @s

#自调用
execute as @e[type=item,tag=weapon_dropping] run schedule function manosaba:weapon/api/drop/drop_test 1t