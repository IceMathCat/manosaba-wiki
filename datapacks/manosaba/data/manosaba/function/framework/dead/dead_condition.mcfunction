##返回值为1时 检测下推  返回值为0时 检测终止

# scoreboard players set @s deadtest 0
#死亡前检测--魔法部分
execute as @s unless function magics:dead_test/magic_dead_test run return fail

#死亡前检测--道具部分
execute store result storage props:undead num int 1 run scoreboard players get @s num
execute as @s unless function props:dead_test/prop_dead_test run return fail
execute as @s unless function props_tiroaw:dead_test/prop_dead_test run return fail
execute as @s unless function props_anan:dead_test/prop_dead_test run return fail
execute as @s unless function props_mtiao:dead_test/prop_dead_test run return fail

#死亡前检测--饰品部分
execute as @s unless function plugins:dead_test/plugin_dead_test run return fail

#死亡效果
execute as @s[scores={undead=0}] run function manosaba:framework/dead/dead_effect with entity @s