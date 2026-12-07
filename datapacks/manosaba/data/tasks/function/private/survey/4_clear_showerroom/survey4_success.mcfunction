##奖励
##任务奖励
execute unless entity @s[scores={role=2..4}] run function tasks:task_frame/exitprog/add {"value":3}
#延时扣除越狱进度
execute unless score @s role matches 1 run scoreboard players add kill_reward exitProg 3

#weapon point reward
tellraw @s[scores={role=2..,weaponCost=..6}] {"text":"武器获取进度上升","color":"green"}
execute as @s[scores={role=2..,weaponCost=..6}] run scoreboard players add @s weaponCost 1

tellraw @s[scores={role=1,witchProg=80..,weaponCost=..6}] {"text":"武器获取进度上升","color":"green"}
execute as @s[scores={role=1,witchProg=80..,weaponCost=..6}] run scoreboard players add @s weaponCost 1

tellraw @s[scores={weaponCost=7..}] {"text":"武器获取进度已达到上限","color":"red"}

#supply reward
function tasks:task_frame/reward_give/random {"posZ":1002}