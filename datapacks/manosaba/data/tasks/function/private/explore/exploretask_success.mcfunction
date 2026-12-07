#weapon point reward
tellraw @s[scores={role=2..,weaponCost=..6}] {"text":"武器获取进度上升","color":"green"}
execute as @s[scores={role=2..,weaponCost=..6}] run scoreboard players add @s weaponCost 1

tellraw @s[scores={role=1,witchProg=80..,weaponCost=..6}] {"text":"武器获取进度上升","color":"green"}
execute as @s[scores={role=1,witchProg=80..,weaponCost=..6}] run scoreboard players add @s weaponCost 1

tellraw @s[scores={weaponCost=7..}] {"text":"武器获取进度已达到上限","color":"red"}

#supply reward
execute store result storage task:explore num int 1 run scoreboard players get @s num
function tasks:private/explore/exploretask_finish with storage task:explore

$function tasks:task_frame/reward_give/random {"posZ":$(posZ)}

