##接收参数 $(deadNum)

#dead name get
$data modify storage player:dead dead_name set from block 1000 45 999 Items[$(deadNum)].components."minecraft:item_name".hover_event.name

#func macro
function manosaba:framework/dead/dead_broadcast/name_get/dead_name_append with storage player:dead