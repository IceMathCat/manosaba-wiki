##接收参数 $(name) $(case)

#icon
data modify storage game:logs msg set value [{text:"⚖  ",color:"#47a3ff"}]

#身份
execute if entity @s[scores={role=1}] run data modify storage game:logs msg append value [{text:"[ ",bold:false,color:gold},{text:"预备魔女",bold:false,color:"#65a5ff"},{text:" ] ",bold:false,color:gold}]
execute if entity @s[scores={role=2}] run data modify storage game:logs msg append value [{text:"[ ",bold:false,color:gold},{text:"共犯",bold:false,color:"#EE9650"},{text:" ] ",bold:false,color:gold}]
execute if entity @s[scores={role=3}] run data modify storage game:logs msg append value [{text:"[ ",bold:false,color:gold},{text:"魔女",bold:false,color:"#FFD2E9"},{text:" ] ",bold:false,color:gold}]
execute if entity @s[scores={role=4}] run data modify storage game:logs msg append value [{text:"[ ",bold:false,color:gold},{text:"杀意魔女",bold:false,color:dark_red},{text:" ] ",bold:false,color:gold}]

#name msg
$data modify storage game:logs msg append value [{text:"$(name)  ",color:red,bold:false},{text:"被众人当作魔女处刑了...",color:yellow,bold:false}]

$data modify storage game:logs msg append value [{text:"\n    [ ",color:gold,italic:false},{text:"第 ",color:dark_purple,italic:true},{text:"$(case)",color:red,italic:true},{text:" 案",color:dark_purple,italic:true},{text:" 庭审",color:light_purple,italic:true},{text:" ]",color:gold,italic:false}]

#func log
function manosaba:game/logs/log_record with storage game:logs
