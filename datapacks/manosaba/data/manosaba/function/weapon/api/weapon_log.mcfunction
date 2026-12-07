##接收参数 $(name) -玩家名 $(custom_name) -物品名 $(color) -颜色 $(item) -实体物品组件 $(id) $(components) -组件 $(day) $(taskC) $(taskT)

#icon
data modify storage game:logs msg set value [{text:"🔪  ",color:"dark_red",bold:true}]

#身份
execute if entity @s[scores={role=1}] run data modify storage game:logs msg append value [{text:"[ ",bold:false,color:gold},{text:"预备魔女?",bold:false,color:"yellow"},{text:" ] ",bold:false,color:gold}]
execute if entity @s[scores={role=2}] run data modify storage game:logs msg append value [{text:"[ ",bold:false,color:gold},{text:"共犯",bold:false,color:"#EE9650"},{text:" ] ",bold:false,color:gold}]
execute if entity @s[scores={role=3}] run data modify storage game:logs msg append value [{text:"[ ",bold:false,color:gold},{text:"魔女",bold:false,color:"#FFD2E9"},{text:" ] ",bold:false,color:gold}]
execute if entity @s[scores={role=4}] run data modify storage game:logs msg append value [{text:"[ ",bold:false,color:gold},{text:"杀意魔女",bold:false,color:dark_red},{text:" ] ",bold:false,color:gold}]

#name msg
$data modify storage game:logs msg append value [{text:"$(name)  ",color:red,bold:false},{text:"拾取了 ",color:yellow,bold:false},{text:"『$(custom_name)』",color:"$(color)",bold:true,underlined:true,hover_event:{action:"show_item",id:"$(id)",components:$(components)}}]

#time log
$data modify storage game:logs msg append value [{text:"\n    [ ",color:gold,italic:false},{text:"第 ",color:dark_purple,italic:true},{text:"$(day)",color:red,italic:true},{text:" 天",color:dark_purple,italic:true},{text:"  任务 ",color:light_purple,italic:true},{text:"$(taskC)",color:gold,italic:true},{text:" 余 ",color:dark_purple,italic:true},{text:"$(taskT)",color:yellow,italic:true},{text:" 秒",color:dark_purple,italic:true},{text:" ]",color:gold,italic:false}]

#func repo
function manosaba:game/logs/msg_send with storage game:logs

#func log
function manosaba:game/logs/log_record
