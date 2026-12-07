##自调用 1t循环随机遍历所有参与玩家

#assign try begin
execute as @r[scores={ready=1,dead=0,MagicSort=0}] run function manosaba:game/operation/magic/sort_random

#storage clear
data remove storage magic:data sort_test

#recycle
execute if entity @a[scores={ready=1,dead=0,MagicSort=0}] run schedule function manosaba:game/operation/magic/magic_assign 1t