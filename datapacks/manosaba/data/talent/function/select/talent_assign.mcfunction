#talent assign begin
execute as @r[scores={ready=1,dead=0,TalentSort=0}] run function talent:select/talent_random

#storage clear
data remove storage talent:data talent_test

#recycle 自调用循环
execute if entity @a[scores={ready=1,dead=0,TalentSort=0}] run schedule function talent:select/talent_assign 1t
