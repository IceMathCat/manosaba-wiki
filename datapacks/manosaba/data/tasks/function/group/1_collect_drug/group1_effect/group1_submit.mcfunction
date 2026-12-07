scoreboard players operation #task:group groupprogress += @s groupsurvey
scoreboard players set @s groupsurvey 0
tellraw @s [\
    {"text":"提交成功","color":"green","bold":true,"italic":false},\
]
tellraw @a [\
    {"text":"任务进度:","color":"yellow","bold":true,"italic":false},\
    {score:{name:"#task:group",objective:"groupprogress"},"color":aqua,"bold":true,"italic":false},\
    {"text":"/8","color":"yellow","bold":true,"italic":false},\
]