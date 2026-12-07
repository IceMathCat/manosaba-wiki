execute unless entity @n[tag=selected,tag=group3] run return 0

##达限检测
execute if entity @s[scores={groupsurvey=1..}] run return run function tasks:group/3_transport_food/effect/full

##奖励
scoreboard players add @s groupsurvey 1
tag @n[tag=selected,tag=group3] remove selected
tag @s remove selected
tellraw @s [\
    {"text":"装载了一瓶水(目前共携带了 ","color":"green","bold":true,"italic":false},\
    {score:{name:"@s",objective:"groupsurvey"},"color":aqua,"bold":true,"italic":false},\
    {"text":" 个)","color":"green","bold":true,"italic":false},\
]