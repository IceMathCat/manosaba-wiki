
#tellraw
$tellraw @s [{text:"*  "},{text:"看起来很危险，你决定留意它的位置...    ",color:yellow,italic:true},{text:"『$(custom_name)』",color:"$(color)",bold:true,underlined:true,hover_event:{action:"show_item",id:"$(id)",components:$(components)}}]
#sound
playsound manosaba:notice

#storage clear
data remove storage weapon:data get