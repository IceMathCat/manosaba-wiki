##全局事件记录 -先将记录的消息存入game:logs msg

data modify storage game:logs msg append value {"text":"\n"}
function manosaba:game/logs/log_record_macro with storage game:logs

#logNum +1
scoreboard players add manosaba:data logNum 1

#rmv
data remove storage game:logs msg