
#tellraw
$tellraw @s [{text:"*  "},{text:"你犹豫了一下，鬼使神差的想伸出手...但最终还是打消了念头...    ",color:red,italic:true},{text:"『$(custom_name)』",color:"$(color)",bold:true,underlined:true,hover_event:{action:"show_item",id:"$(id)",components:$(components)}}]
#sound
playsound manosaba:notice

#storage clear
data remove storage weapon:data get