##接收参数 $(name) -转变玩家名

$data modify storage game:logs msg set value [{text:"⚠  ",color:gold},{text:"$(name)  ",color:red,bold:false},{text:"不堪承受精神之重压，成为了杀意魔女...",color:yellow,bold:false}]

$data modify storage game:logs msg append value [{text:"\n    [ ",color:gold,italic:false},{text:"第 ",color:dark_purple,italic:true},{text:"$(day)",color:red,italic:true},{text:" 天",color:dark_purple,italic:true},{text:"  任务 ",color:light_purple,italic:true},{text:"$(taskC)",color:gold,italic:true},{text:" 余 ",color:dark_purple,italic:true},{text:"$(taskT)",color:yellow,italic:true},{text:" 秒",color:dark_purple,italic:true},{text:" ]",color:gold,italic:false}]

#repo
function manosaba:game/logs/msg_send with storage game:logs

#func log
function manosaba:game/logs/log_record with storage game:logs

# #data remove
# data remove storage game:logs msg