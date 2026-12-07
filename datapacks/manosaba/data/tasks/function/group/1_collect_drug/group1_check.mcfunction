execute unless entity @n[tag=selected,tag=group1] run return 0

##达限检测
execute if entity @s[scores={groupsurvey=3..}] run return run function tasks:group/1_collect_drug/group1_effect/group1_full


##奖励
scoreboard players add @s groupsurvey 1
tag @n[tag=selected,tag=group1] remove groupP
tag @n[tag=selected,tag=group1] remove selected
tag @s remove selected
tellraw @s [\
    {"text":"找到了一个药瓶(目前共携带了 ","color":"green","bold":true,"italic":false},\
    {score:{name:"@s",objective:"groupsurvey"},"color":aqua,"bold":true,"italic":false},\
    {"text":" 个)","color":"green","bold":true,"italic":false},\
]