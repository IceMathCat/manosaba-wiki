
#tellraw
$tellraw @s [{text:"*  "},{text:"心中想悄悄占有的念头仅产生了一瞬便被你否决了...    ",color:gold,italic:true},{text:"『$(custom_name)』",color:"$(color)",bold:true,underlined:true,hover_event:{action:"show_item",id:"$(id)",components:$(components)}}]
#sound
playsound manosaba:notice

#storage clear
data remove storage weapon:data get