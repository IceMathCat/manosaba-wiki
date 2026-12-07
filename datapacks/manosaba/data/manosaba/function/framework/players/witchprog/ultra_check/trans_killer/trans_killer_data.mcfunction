##接收参数 $(num) -转变玩家号数 $(day) $(taskC) $(taskT)

#静态存储更新
$data modify storage game:player.$(num) role set value 4

#name get
$data modify storage game:role_trans name set from block 1000 45 999 Items[$(num)].components."minecraft:item_name".hover_event.name

#log append macro
function manosaba:framework/players/witchprog/ultra_check/trans_killer/trans_log with storage game:role_trans