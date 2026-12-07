# 处理绑定请求
execute as @a[scores={bind_trigger=1..}] run function talent:effection/13_ability_soul_bond/do_bind

# 处理死亡检测
execute as @a[scores={bond_target=1..}] run function talent:effection/13_ability_soul_bond/death_check

# 自循环
schedule clear talent:effection/13_ability_soul_bond/tick
schedule function talent:effection/13_ability_soul_bond/tick 20t