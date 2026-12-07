execute unless entity @n[tag=selected,tag=group2] run return 0

##奖励
scoreboard players add #task:group groupprogress 1
tag @n[tag=selected,tag=group2] remove groupP
tag @n[tag=selected,tag=group2] remove selected
tag @s remove selected
tellraw @s [\
    {"text":"此处清理完毕 ","color":"green","bold":true,"italic":false}\
]
tellraw @a [\
    {"text":"任务进度:","color":"yellow","bold":true,"italic":false},\
    {score:{name:"#task:group",objective:"groupprogress"},"color":aqua,"bold":true,"italic":false},\
    {"text":"/20","color":"yellow","bold":true,"italic":false},\
]