$tellraw @s [\
    {text:"* ",bold:true,color:white},\
    {text:" $(num) $(name)",color:gold,bold:true},\
    "    ",\
    {text:"［查询］",color:blue,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger profile set $(num)"}}\
]