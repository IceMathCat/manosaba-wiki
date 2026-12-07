##接收参数 $(name) $(name_color) $(hover) $(desc)

tellraw @s " "
$tellraw @s [{text:"*  "},{text:"『$(name)』",color:"$(name_color)","bold":true,underlined:true,hover_event:{action:"show_text","value":{text:"$(hover)",color:"#fcb7d2",italic:true}}},{text:"    (指针悬浮以查看详细)",color:gray,italic:true}]
tellraw @s " "