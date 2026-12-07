scoreboard players remove @a[tag=vampire,scores={vampire=1..}] vampire 1

#生命恢复，抗性提升
effect give @a[tag=vampire] resistance infinite 0 true
effect give @s[tag=vampire] regeneration infinite 1 true


#调整血量上限函数（内含消除计划
execute as @a[tag=vampire,scores={vampire=1}] run return run function props_mtiao:effection/vampire/health



#字面意思 手动停止
#execute if entity @a[tag=vampire,scores={vampire=0}] run schedule clear props_mtiao:effection/vampire/vampire_tick
#execute if entity @a[tag=vampire,scores={vampire=0}] run return 1



#自调用循环/应在vampire=0时消除计划
execute if entity @a[tag=vampire] unless entity @s[scores={vampire=0}] run schedule function props_mtiao:effection/vampire/vampire_tick 1s replace


#vampire=!0是代表转换阶段，=0时转变成功并符合条件触发health函数，循环修改是因为循环函数没有按计划消除，所以重复检测并重复调整血量上限

