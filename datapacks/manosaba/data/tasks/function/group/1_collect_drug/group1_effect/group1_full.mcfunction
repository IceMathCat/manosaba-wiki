tellraw @s [\
    {"text":"携带数量达到上限(","color":"red","bold":true,"italic":false},\
    {score:{name:"@s",objective:"groupsurvey"},"color":aqua,"bold":true,"italic":false},\
    {"text":" 个),请前往任务地点提交","color":"red","bold":true,"italic":false},\
]
tag @n[tag=selected,tag=group1] remove selected
tag @s remove selected