##物资系列
tag @s[tag=supply] add selected
$execute if entity @s[tag=selected] run tag @a[scores={num=$(num)}] add selected
execute if entity @s[tag=selected] run return 1

##任务系列
execute unless score manosaba:data taskT matches 0.. run return 0
#个人调查任务
$tag @s[tag=surveyP,tag=survey$(taskNum)] add selected
$execute if entity @s[tag=selected] run tag @a[scores={num=$(num)}] add selected
execute if entity @s[tag=selected] run return 1

$execute if entity @s[tag=!surveyP,tag=survey$(taskNum)] run tellraw @a[scores={num=$(num)}] {"text":"未发现有价值的信息/物品...","color":"red"}
$execute if entity @s[tag=!surveyP,tag=survey$(taskNum)] run return 0

#团体任务
tag @s[tag=groupP] add selected
$execute if entity @s[tag=selected] run tag @a[scores={num=$(num)}] add selected
execute if entity @s[tag=selected] run return 1

$execute if entity @s[tag=group] run tellraw @a[scores={num=$(num)}] {"text":"未发现有价值的信息/物品...","color":"red"}
execute if entity @s[tag=group] run return 0

##default
$tellraw @a[scores={num=$(num)}] {"text":"似乎找错了地方...","color":"red"}
return 0
